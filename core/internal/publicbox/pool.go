package publicbox

import (
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"math/rand/v2"
	"net"
	"net/http"
	"os"
	"path/filepath"
	"sort"
	"strconv"
	"strings"
	"sync"
	"time"
)

// Source is a public subscription and its jsDelivr mirror.
type Source struct {
	URL    string
	Mirror string
}

// DefaultSources are public, community-run subscription lists on GitHub.
// Their servers are run by unknown third parties.
var DefaultSources = []Source{
	gh("mahdibland/V2RayAggregator", "master", "sub/sub_merge.txt"),
	gh("mahdibland/V2RayAggregator", "master", "Eternity.txt"),
	gh("MatinGhanbari/v2ray-configs", "main", "subscriptions/v2ray/all_sub.txt"),
	gh("MatinGhanbari/v2ray-configs", "main", "subscriptions/v2ray/super-sub.txt"),
	gh("ALIILAPRO/v2rayNG-Config", "main", "sub.txt"),
	gh("Pawdroid/Free-servers", "main", "sub"),
	gh("roosterkid/openproxylist", "main", "V2RAY_BASE64.txt"),
	gh("barry-far/V2ray-Config", "main", "Sub1.txt"),
}

func gh(repo, branch, path string) Source {
	return Source{
		URL:    "https://raw.githubusercontent.com/" + repo + "/" + branch + "/" + path,
		Mirror: "https://cdn.jsdelivr.net/gh/" + repo + "@" + branch + "/" + path,
	}
}

// mirrorOf is the jsDelivr copy of a raw.githubusercontent.com URL, or "".
func mirrorOf(u string) string {
	rest, ok := strings.CutPrefix(u, "https://raw.githubusercontent.com/")
	if !ok {
		return ""
	}
	parts := strings.SplitN(rest, "/", 4)
	if len(parts) < 4 {
		return ""
	}
	return gh(parts[0]+"/"+parts[1], parts[2], parts[3]).Mirror
}

// Entry is one tested config in the pool.
type Entry struct {
	URI      string    `json:"uri"`
	Name     string    `json:"name"`
	Protocol string    `json:"protocol"`
	Country  string    `json:"country"`
	DelayMS  int       `json:"delay_ms"`
	TestedAt time.Time `json:"tested_at"`
	// Fails counts failed tests since it was last good; it leaves the
	// pool after a few.
	Fails int `json:"fails,omitempty"`
}

// PoolData is the pool as kept in nyx-public-pool.json.
type PoolData struct {
	UpdatedAt time.Time          `json:"updated_at"`
	Countries map[string][]Entry `json:"countries"`
}

const poolFile = "nyx-public-pool.json"

func loadPool(dir string) PoolData {
	var p PoolData
	if b, err := os.ReadFile(filepath.Join(dir, poolFile)); err == nil {
		_ = json.Unmarshal(b, &p)
	}
	if p.Countries == nil {
		p.Countries = map[string][]Entry{}
	}
	return p
}

func savePool(dir string, p PoolData) error {
	b, err := json.Marshal(p)
	if err != nil {
		return err
	}
	return writeAtomic(filepath.Join(dir, poolFile), b)
}

// Count is how many configs the pool holds.
func (p PoolData) Count() int {
	n := 0
	for _, list := range p.Countries {
		n += len(list)
	}
	return n
}

// Best is the pool's configs, fastest first: country's first when it has
// any, then the rest.
func (p PoolData) Best(country string) []Entry {
	var first, rest []Entry
	for _, c := range sortedKeys(p.Countries) {
		for _, e := range p.Countries[c] {
			if country != "" && strings.EqualFold(c, country) {
				first = append(first, e)
			} else {
				rest = append(rest, e)
			}
		}
	}
	byDelay := func(l []Entry) {
		sort.SliceStable(l, func(i, j int) bool { return l[i].DelayMS < l[j].DelayMS })
	}
	byDelay(first)
	byDelay(rest)
	return append(first, rest...)
}

// maxSourceBytes bounds one subscription's download.
const maxSourceBytes = 16 << 20

// fetcher downloads a source: straight, then from its mirror, then
// through the running config (when one runs: a source blocked here may be
// reachable through it).
type fetcher struct {
	direct  *http.Client
	through func() *http.Client
}

func newDirectClient(dns func() string) *http.Client {
	dialer := &net.Dialer{Timeout: 10 * time.Second}
	return &http.Client{
		Timeout: 40 * time.Second,
		Transport: &http.Transport{
			DialContext: func(ctx context.Context, network, addr string) (net.Conn, error) {
				d := *dialer
				if dns != nil {
					d.Resolver = Resolver(dns())
				}
				return d.DialContext(ctx, network, addr)
			},
			ForceAttemptHTTP2:   true,
			TLSHandshakeTimeout: 15 * time.Second,
			IdleConnTimeout:     30 * time.Second,
		},
	}
}

func get(ctx context.Context, c *http.Client, u string) (string, error) {
	if c == nil {
		return "", errors.New("no client")
	}
	req, err := http.NewRequestWithContext(ctx, http.MethodGet, u, nil)
	if err != nil {
		return "", err
	}
	req.Header.Set("User-Agent", "NyxonFX")
	resp, err := c.Do(req)
	if err != nil {
		return "", err
	}
	defer resp.Body.Close()
	if resp.StatusCode != http.StatusOK {
		return "", fmt.Errorf("HTTP %d", resp.StatusCode)
	}
	b, err := io.ReadAll(io.LimitReader(resp.Body, maxSourceBytes))
	return string(b), err
}

func (f *fetcher) fetch(ctx context.Context, s Source) (string, error) {
	urls := []string{s.URL}
	if s.Mirror != "" {
		urls = append(urls, s.Mirror)
	}
	var lastErr error
	for _, u := range urls {
		body, err := get(ctx, f.direct, u)
		if err == nil && strings.TrimSpace(body) != "" {
			return body, nil
		}
		lastErr = err
	}
	if f.through != nil {
		if c := f.through(); c != nil {
			for _, u := range urls {
				body, err := get(ctx, c, u)
				if err == nil && strings.TrimSpace(body) != "" {
					return body, nil
				}
				lastErr = err
			}
		}
	}
	if lastErr == nil {
		lastErr = errors.New("empty")
	}
	return "", lastErr
}

// tcpReach times a TCP connection to the link's server: -1 when it fails.
func tcpReach(ctx context.Context, l *Link, timeout time.Duration, dns string) int {
	d := net.Dialer{Timeout: timeout, Resolver: Resolver(dns)}
	start := time.Now()
	c, err := d.DialContext(ctx, "tcp", net.JoinHostPort(l.Host, strconv.Itoa(l.Port)))
	if err != nil {
		return -1
	}
	_ = c.Close()
	ms := int(time.Since(start) / time.Millisecond)
	if ms < 1 {
		ms = 1
	}
	return ms
}

// RefreshReport says what a refresh did.
type RefreshReport struct {
	Fetched int      `json:"fetched"`
	Unique  int      `json:"unique"`
	Tested  int      `json:"tested"`
	Working int      `json:"working"`
	Kept    int      `json:"kept"`
	Errors  []string `json:"errors,omitempty"`
}

// refreshPool fetches the sources, tests a bounded sample, and keeps the
// best few per exit country. old's configs are tested again too.
func refreshPool(ctx context.Context, s Settings, sources []Source, old PoolData, f *fetcher, dns string) (PoolData, RefreshReport) {
	var rep RefreshReport
	var mu sync.Mutex
	var wg sync.WaitGroup
	var texts []string
	for _, src := range sources {
		wg.Add(1)
		go func() {
			defer wg.Done()
			body, err := f.fetch(ctx, src)
			mu.Lock()
			defer mu.Unlock()
			if err != nil {
				rep.Errors = append(rep.Errors, src.URL+": "+err.Error())
				return
			}
			texts = append(texts, body)
		}()
	}
	wg.Wait()

	seen := map[string]bool{}
	var tcp, udp []*Link
	add := func(l *Link) {
		if l.UDP() && !QUICSupported {
			return
		}
		k := l.Key()
		if seen[k] {
			return
		}
		seen[k] = true
		if l.UDP() {
			udp = append(udp, l)
		} else {
			tcp = append(tcp, l)
		}
	}
	// The pool's own configs first: they worked last time.
	var oldLinks []*Link
	for _, e := range old.Best("") {
		if l, err := ParseLink(e.URI); err == nil {
			oldLinks = append(oldLinks, l)
			add(l)
		}
	}
	for _, t := range texts {
		links := ParseList(t)
		rep.Fetched += len(links)
		for _, l := range links {
			add(l)
		}
	}
	rep.Unique = len(tcp) + len(udp)

	// Stage 1: a quick TCP reachability check of a bounded sample.
	shuffle := func(l []*Link) {
		rand.Shuffle(len(l), func(i, j int) { l[i], l[j] = l[j], l[i] })
	}
	nOld := 0
	for _, l := range oldLinks {
		if !l.UDP() {
			nOld++
		}
	}
	if nOld < len(tcp) {
		shuffle(tcp[nOld:])
	}
	shuffle(udp)
	sample := min(len(tcp), s.MaxTest*8)
	type reach struct {
		l  *Link
		ms int
	}
	reached := make([]reach, 0, sample)
	{
		sem := make(chan struct{}, 64)
		var rmu sync.Mutex
		var rwg sync.WaitGroup
		for _, l := range tcp[:sample] {
			if ctx.Err() != nil {
				break
			}
			rwg.Add(1)
			sem <- struct{}{}
			go func() {
				defer rwg.Done()
				defer func() { <-sem }()
				if ms := tcpReach(ctx, l, 2500*time.Millisecond, dns); ms > 0 {
					rmu.Lock()
					reached = append(reached, reach{l, ms})
					rmu.Unlock()
				}
			}()
		}
		rwg.Wait()
	}
	sort.Slice(reached, func(i, j int) bool { return reached[i].ms < reached[j].ms })

	// Stage 2: the full test through sing-box, with the exit country.
	var candidates []*Link
	quic := min(len(udp), s.MaxTest/5)
	for _, r := range reached {
		if len(candidates) >= s.MaxTest-quic {
			break
		}
		candidates = append(candidates, r.l)
	}
	candidates = append(candidates, udp[:quic]...)
	rep.Tested = len(candidates)
	results := BatchTest(ctx, candidates, s.TestURL, s.timeout(), dns, s.Concurrency, true)

	next := PoolData{UpdatedAt: time.Now(), Countries: map[string][]Entry{}}
	for i, r := range results {
		if r.DelayMS <= 0 {
			continue
		}
		rep.Working++
		l := candidates[i]
		c := r.Country
		if c == "" {
			c = FlagCountry(l.Name)
		}
		if c == "" {
			c = "ZZ" // unknown
		}
		next.Countries[c] = append(next.Countries[c], Entry{
			URI: l.URI, Name: l.Name, Protocol: l.Protocol, Country: c,
			DelayMS: r.DelayMS, TestedAt: time.Now(),
		})
	}
	for c, list := range next.Countries {
		sort.SliceStable(list, func(i, j int) bool { return list[i].DelayMS < list[j].DelayMS })
		if len(list) > s.PerCountry {
			list = list[:s.PerCountry]
		}
		next.Countries[c] = list
		rep.Kept += len(list)
	}
	return next, rep
}
