package publicbox

import (
	"context"
	"encoding/json"
	"errors"
	"net/http"
	"strings"
	"sync"
	"time"
)

// Manager is the public configs' engine: the running config (Runner), the
// pool, the automatic switch and the pool's refresh.
type Manager struct {
	dir string
	dns *DNSPicker

	mu       sync.Mutex
	settings Settings
	runner   *Runner
	pool     PoolData
	stop     context.CancelFunc // ends the loops of the running session

	// Status.
	auto        bool // started from the pool (no config chosen by hand)
	country     string
	lastDelay   int
	lastCheck   time.Time
	lastSwitch  time.Time
	switches    int
	slow, fails int
	lastError   string
	recentBad   map[string]time.Time // configs that just failed, by URI

	refreshMu   sync.Mutex // one refresh at a time
	refreshing  bool
	lastRefresh time.Time
	lastReport  *RefreshReport
}

// NewManager keeps its files in dir (the app's data folder).
func NewManager(dir string) *Manager {
	pool := loadPool(dir)
	return &Manager{
		dir:         dir,
		dns:         NewDNSPicker(),
		settings:    loadSettings(dir),
		pool:        pool,
		lastDelay:   -1,
		recentBad:   map[string]time.Time{},
		lastRefresh: pool.UpdatedAt,
	}
}

// SetDNS takes the phone's DNS servers.
func (m *Manager) SetDNS(servers []string) { m.dns.Set(servers) }

// DNS is the DNS server in use.
func (m *Manager) DNS() string { return m.dns.Get() }

// Settings are the current settings.
func (m *Manager) Settings() Settings {
	m.mu.Lock()
	defer m.mu.Unlock()
	return m.settings
}

// SetSettings merges the JSON object raw into the settings and saves them.
func (m *Manager) SetSettings(raw []byte) (Settings, error) {
	m.mu.Lock()
	defer m.mu.Unlock()
	s := m.settings
	if err := json.Unmarshal(raw, &s); err != nil {
		return m.settings, err
	}
	s = s.normalized()
	if err := saveSettings(m.dir, s); err != nil {
		return m.settings, err
	}
	m.settings = s
	return s, nil
}

func (m *Manager) ensureRunner() (*Runner, error) {
	if m.runner != nil {
		return m.runner, nil
	}
	r, err := NewRunner(m.dns.Get)
	if err != nil {
		return nil, err
	}
	m.runner = r
	return r, nil
}

// Address is the local inbound: "127.0.0.1:port", user, password. Its
// port stays the same while the Manager lives.
func (m *Manager) Address() (string, string, string, error) {
	m.mu.Lock()
	defer m.mu.Unlock()
	r, err := m.ensureRunner()
	if err != nil {
		return "", "", "", err
	}
	a, u, p := r.Address()
	return a, u, p, nil
}

// Start runs link (a config chosen by hand), replacing the one running.
func (m *Manager) Start(link *Link) error {
	return m.start(link, false)
}

// StartAuto runs the pool's best config, in country first when it is set
// (else the settings' country); the pool is fetched first when empty.
func (m *Manager) StartAuto(ctx context.Context, country string) error {
	m.mu.Lock()
	if country == "" {
		country = m.settings.Country
	}
	empty := m.pool.Count() == 0
	m.mu.Unlock()
	if empty {
		if _, err := m.Refresh(ctx); err != nil {
			return err
		}
	}
	m.mu.Lock()
	candidates := m.pool.Best(country)
	s := m.settings
	m.mu.Unlock()
	if len(candidates) == 0 {
		return errors.New("no working public config found")
	}
	for _, e := range firstN(candidates, 8) {
		l, err := ParseLink(e.URI)
		if err != nil {
			continue
		}
		r := Test(ctx, l, s.TestURL, s.timeout(), m.dns.Get(), false)
		if r.DelayMS <= 0 {
			m.markBad(e.URI)
			continue
		}
		return m.start(l, true)
	}
	return errors.New("no public config answered")
}

func firstN[T any](l []T, n int) []T {
	if len(l) > n {
		return l[:n]
	}
	return l
}

func (m *Manager) start(link *Link, auto bool) error {
	m.mu.Lock()
	r, err := m.ensureRunner()
	stealth := m.settings.Stealth
	m.mu.Unlock()
	if err != nil {
		return err
	}
	run := link
	if stealth { // NyxonFX Stealth mode (stealth.go)
		run = stealthLink(link)
	}
	if err := r.Start(run); err != nil {
		m.mu.Lock()
		m.lastError = err.Error()
		m.mu.Unlock()
		return err
	}
	m.mu.Lock()
	m.auto = auto
	m.country = ""
	m.slow, m.fails = 0, 0
	m.lastDelay = -1
	m.lastError = ""
	m.lastSwitch = time.Now()
	if m.stop == nil {
		ctx, cancel := context.WithCancel(context.Background())
		m.stop = cancel
		go m.loop(ctx)
	}
	m.mu.Unlock()
	go m.learnCountry(run)
	return nil
}

// learnCountry asks where the new config's traffic leaves from.
func (m *Manager) learnCountry(link *Link) {
	m.mu.Lock()
	r, s := m.runner, m.settings
	m.mu.Unlock()
	if r == nil {
		return
	}
	c := r.Country(context.Background(), s.timeout())
	if c == "" {
		c = FlagCountry(link.Name)
	}
	m.mu.Lock()
	if r.Current() == link {
		m.country = c
	}
	m.mu.Unlock()
}

// Stop ends the running config and the loops.
func (m *Manager) Stop() {
	m.mu.Lock()
	r := m.runner
	if m.stop != nil {
		m.stop()
		m.stop = nil
	}
	m.country = ""
	m.lastDelay = -1
	m.mu.Unlock()
	if r != nil {
		r.Stop()
	}
}

// Running reports whether a config runs.
func (m *Manager) Running() bool {
	m.mu.Lock()
	r := m.runner
	m.mu.Unlock()
	return r != nil && r.Current() != nil
}

// Delay tests the running config now.
func (m *Manager) Delay(ctx context.Context) (int, error) {
	m.mu.Lock()
	r, s := m.runner, m.settings
	m.mu.Unlock()
	if r == nil {
		return -1, errors.New("not running")
	}
	ms, err := r.Delay(ctx, s.TestURL, s.timeout())
	m.mu.Lock()
	m.lastDelay, m.lastCheck = ms, time.Now()
	m.mu.Unlock()
	return ms, err
}

// loop checks the running config and refreshes the pool on schedule.
func (m *Manager) loop(ctx context.Context) {
	for {
		s := m.Settings()
		wait := time.Duration(s.CheckIntervalSec) * time.Second
		select {
		case <-ctx.Done():
			return
		case <-time.After(wait):
		}
		m.check(ctx)
		m.mu.Lock()
		due := time.Since(m.lastRefresh) > time.Duration(s.RefreshMin)*time.Minute
		m.mu.Unlock()
		if due && ctx.Err() == nil {
			go func() { _, _ = m.Refresh(ctx) }()
		}
	}
}

// check tests the running config and switches when it is slow or fails.
func (m *Manager) check(ctx context.Context) {
	ms, err := m.Delay(ctx)
	if ctx.Err() != nil {
		return
	}
	m.mu.Lock()
	s := m.settings
	if err != nil || ms <= 0 {
		m.fails++
		m.slow = 0
	} else if ms > s.MaxDelayMS {
		m.slow++
		m.fails = 0
	} else {
		m.slow, m.fails = 0, 0
	}
	need := m.fails >= s.FailChecks || m.slow >= s.SlowChecks
	cool := time.Since(m.lastSwitch) >= time.Duration(s.CooldownSec)*time.Second
	country := m.country
	var current string
	if m.runner != nil {
		if l := m.runner.Current(); l != nil {
			current = l.URI
		}
	}
	m.mu.Unlock()
	if !need || !cool || !s.AutoSwitch {
		return
	}
	// A Multi-Hop chain is the user's own pair (chain.go): two hops are
	// slower by design, so it is never swapped for a single pool config.
	if strings.HasPrefix(current, ChainScheme+"://") {
		return
	}
	if current != "" {
		m.markBad(current)
	}
	m.switchAway(ctx, country, current)
}

func (m *Manager) markBad(uri string) {
	m.mu.Lock()
	defer m.mu.Unlock()
	m.recentBad[uri] = time.Now()
	for u, t := range m.recentBad {
		if time.Since(t) > 30*time.Minute {
			delete(m.recentBad, u)
		}
	}
	// A pool config that failed loses its place after three failures.
	for c, list := range m.pool.Countries {
		for i := range list {
			if list[i].URI == uri {
				list[i].Fails++
			}
		}
		kept := list[:0]
		for _, e := range list {
			if e.Fails < 3 {
				kept = append(kept, e)
			}
		}
		m.pool.Countries[c] = kept
	}
}

// switchAway moves to the best pool config that answers: the same
// country's first.
func (m *Manager) switchAway(ctx context.Context, country, current string) {
	m.mu.Lock()
	candidates := m.pool.Best(country)
	s := m.settings
	last := m.lastDelay
	bad := make(map[string]bool, len(m.recentBad))
	for u := range m.recentBad {
		bad[u] = true
	}
	m.mu.Unlock()
	tried := 0
	for _, e := range candidates {
		if e.URI == current || bad[e.URI] {
			continue
		}
		if tried >= 6 || ctx.Err() != nil {
			break
		}
		tried++
		l, err := ParseLink(e.URI)
		if err != nil {
			continue
		}
		r := Test(ctx, l, s.TestURL, s.timeout(), m.dns.Get(), false)
		if !better(r.DelayMS, last, s.MaxDelayMS) {
			if r.DelayMS <= 0 {
				m.markBad(e.URI)
			}
			continue
		}
		if ctx.Err() != nil {
			return
		}
		if err := m.start(l, true); err == nil {
			m.mu.Lock()
			m.switches++
			m.mu.Unlock()
			return
		}
	}
	m.mu.Lock()
	m.lastSwitch = time.Now() // nothing better now: wait a cooldown
	m.lastError = "no better config found"
	m.mu.Unlock()
}

// better reports whether a candidate that tested at ms is worth switching
// to from a config whose last test was last (-1: it failed): within the
// limit, or, when nothing is, clearly (a quarter) faster than the current
// one. A dead current config takes anything up to three times the limit.
// This keeps the switch from flapping between two configs that are both a
// little over the limit.
func better(ms, last, limit int) bool {
	switch {
	case ms <= 0:
		return false
	case ms <= limit:
		return true
	case last <= 0:
		return ms <= limit*3
	default:
		return ms*4 <= last*3
	}
}

func (m *Manager) sources() []Source {
	s := m.Settings()
	if len(s.Sources) == 0 {
		return DefaultSources
	}
	out := make([]Source, 0, len(s.Sources))
	for _, u := range s.Sources {
		out = append(out, Source{URL: u, Mirrors: mirrorsOf(u)})
	}
	return out
}

// ErrRefreshing: a refresh already runs.
var ErrRefreshing = errors.New("a refresh is already running")

// Refresh fetches the sources and tests them again; the pool is kept as it
// was when nothing works (no network).
func (m *Manager) Refresh(ctx context.Context) (RefreshReport, error) {
	if !m.refreshMu.TryLock() {
		return RefreshReport{}, ErrRefreshing
	}
	defer m.refreshMu.Unlock()
	m.mu.Lock()
	m.refreshing = true
	old, s := m.pool, m.settings
	r := m.runner
	m.mu.Unlock()
	defer func() {
		m.mu.Lock()
		m.refreshing = false
		m.mu.Unlock()
	}()
	f := &fetcher{direct: newDirectClient(m.dns.Get)}
	if r != nil {
		f.through = func() *http.Client { return r.HTTPClient(40 * time.Second) }
	}
	publish := func(p PoolData) {
		m.mu.Lock()
		m.pool = p
		m.mu.Unlock()
	}
	next, rep := refreshPool(ctx, s, m.sources(), old, f, m.dns.Get(), publish)
	m.mu.Lock()
	m.lastRefresh = time.Now()
	m.lastReport = &rep
	if next.Count() > 0 {
		m.pool = next
	}
	pool := m.pool
	m.mu.Unlock()
	if next.Count() == 0 {
		if len(rep.Errors) > 0 {
			return rep, errors.New(rep.Errors[0])
		}
		return rep, errors.New("no working public config found")
	}
	return rep, savePool(m.dir, pool)
}

// Pool is the pool now.
func (m *Manager) Pool() PoolData {
	m.mu.Lock()
	defer m.mu.Unlock()
	out := PoolData{UpdatedAt: m.pool.UpdatedAt, Countries: map[string][]Entry{}}
	for c, l := range m.pool.Countries {
		out.Countries[c] = append([]Entry(nil), l...)
	}
	return out
}

// Status is what the app shows.
type Status struct {
	Running     bool           `json:"running"`
	Auto        bool           `json:"auto"`
	Name        string         `json:"name,omitempty"`
	URI         string         `json:"uri,omitempty"`
	Protocol    string         `json:"protocol,omitempty"`
	Country     string         `json:"country,omitempty"`
	DelayMS     int            `json:"delay_ms"`
	CheckedAt   *time.Time     `json:"checked_at,omitempty"`
	Switches    int            `json:"switches"`
	Error       string         `json:"error,omitempty"`
	Refreshing  bool           `json:"refreshing"`
	RefreshedAt *time.Time     `json:"refreshed_at,omitempty"`
	PoolSize    int            `json:"pool_size"`
	Report      *RefreshReport `json:"report,omitempty"`
	QUIC        bool           `json:"quic"`
}

// Status says what runs now.
func (m *Manager) Status() Status {
	m.mu.Lock()
	defer m.mu.Unlock()
	st := Status{
		Auto: m.auto, Country: m.country, DelayMS: m.lastDelay,
		Switches: m.switches, Error: m.lastError, Refreshing: m.refreshing,
		PoolSize: m.pool.Count(), Report: m.lastReport, QUIC: QUICSupported,
	}
	if m.runner != nil {
		if l := m.runner.Current(); l != nil {
			st.Running = true
			st.Name, st.URI, st.Protocol = l.Name, l.URI, l.Protocol
		}
	}
	if !m.lastCheck.IsZero() {
		t := m.lastCheck
		st.CheckedAt = &t
	}
	if !m.lastRefresh.IsZero() {
		t := m.lastRefresh
		st.RefreshedAt = &t
	} else if !m.pool.UpdatedAt.IsZero() {
		t := m.pool.UpdatedAt
		st.RefreshedAt = &t
	}
	return st
}
