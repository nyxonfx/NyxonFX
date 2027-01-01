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
	"strings"
	"sync"
	"time"
)

// Source is a public subscription: its address and other addresses of the
// same file (CDN copies and GitHub proxies), tried when it does not answer:
// raw.githubusercontent.com is often blocked in Iran while one of them is
// not.
type Source struct {
	URL     string
	Mirrors []string
}

// DefaultSources are public, community-run subscription lists on GitHub,
// each refreshed several times a day (checked 2026-12-27: every one
// answered with configs). Their servers are run by unknown third parties.
var DefaultSources = []Source{
	gh("MatinGhanbari/v2ray-configs", "main", "subscriptions/v2ray/super-sub.txt"),
	gh("barry-far/V2ray-Config", "main", "Sub1.txt"),
	gh("mahdibland/V2RayAggregator", "master", "sub/sub_merge.txt"),
	gh("MatinGhanbari/v2ray-configs", "main", "subscriptions/v2ray/all_sub.txt"),
	gh("barry-far/V2ray-Config", "main", "All_Configs_Sub.txt"),
	gh("ALIILAPRO/v2rayNG-Config", "main", "sub.txt"),
	gh("MhdiTaheri/V2rayCollector", "main", "sub/mix"),
	gh("mahdibland/V2RayAggregator", "master", "Eternity.txt"),
	gh("roosterkid/openproxylist", "main", "V2RAY_BASE64.txt"),
	gh("Pawdroid/Free-servers", "main", "sub"),
	// About 8,000 configs, refreshed hourly: maxPerSource bounds what one
	// refresh takes from it.
	gh("AriyanMLZM/github-v2ray-configs", "main", "All/All_Configs_Sub.txt"),
}

// maxPerSource bounds the configs one refresh takes from one source: a
// random sample of its new ones, so a list of thousands neither crowds the
// others out of the tested sample nor holds the phone's CPU and memory.
const maxPerSource = 600

// gh is a file on GitHub with its mirrors: jsDelivr's CDNs (cdn, fastly,
// gcore, testingcf), two GitHub proxies, and github.com's own raw link.
func gh(repo, branch, path string) Source {
	raw := "https://raw.githubusercontent.com/" + repo + "/" + branch + "/" + path
	cdn := "jsdelivr.net/gh/" + repo + "@" + branch + "/" + path
	return Source{
		URL: raw,
		Mirrors: []string{
			"https://cdn." + cdn,
			"https://fastly." + cdn,
			"https://gcore." + cdn,
			"https://testingcf." + cdn,
			"https://gh-proxy.com/" + raw,
			"https://ghproxy.net/" + raw,
			"https://github.com/" + repo + "/raw/" + branch + "/" + path,
		},
	}
}

// mirrorsOf are the mirrors of a raw.githubusercontent.com URL, or nil.
func mirrorsOf(u string) []string {
	rest, ok := strings.CutPrefix(u, "https://raw.githubusercontent.com/")
	if !ok {
		return nil
	}
	parts := strings.SplitN(rest, "/", 4)
	if len(parts) < 4 {
		return nil
	}
	return gh(parts[0]+"/"+parts[1], parts[2], parts[3]).Mirrors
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

// mirrorStagger is how long one address of a source has before the next
// one is tried beside it; attemptTimeout bounds one address.
const (
	mirrorStagger  = 3 * time.Second
	attemptTimeout = 25 * time.Second
)

func (f *fetcher) fetch(ctx context.Context, s Source) (string, error) {
	urls := append([]string{s.URL}, s.Mirrors...)
	body, err := race(ctx, f.direct, urls)
	if err == nil {
		return body, nil
	}
	if f.through != nil {
		if c := f.through(); c != nil {
			if body, err2 := race(ctx, c, urls); err2 == nil {
				return body, nil
			}
		}
	}
	return "", err
}

// race asks urls for the same file: the first at once, each next one
// mirrorStagger later (or as soon as an earlier one fails), and answers
// the first that gives a non-empty body; the rest are cancelled.
func race(ctx context.Context, c *http.Client, urls []string) (string, error) {
	if len(urls) == 0 {
		return "", errors.New("no address")
	}
	ctx, cancel := context.WithCancel(ctx)
	defer cancel()
	type answer struct {
		body string
		err  error
	}
	answers := make(chan answer, len(urls))
	start := func(u string) {
		go func() {
			actx, acancel := context.WithTimeout(ctx, attemptTimeout)
			defer acancel()
			body, err := get(actx, c, u)
			if err == nil && strings.TrimSpace(body) == "" {
				err = errors.New("empty")
			}
			answers <- answer{body, err}
		}()
	}
	next, pending := 0, 0
	launch := func() {
		if next < len(urls) {
			start(urls[next])
			next++
			pending++
		}
	}
	launch()
	timer := time.NewTimer(mirrorStagger)
	defer timer.Stop()
	var lastErr error
	for pending > 0 {
		select {
		case <-ctx.Done():
			return "", ctx.Err()
		case <-timer.C:
			launch()
			timer.Reset(mirrorStagger)
		case a := <-answers:
			pending--
			if a.err == nil {
				return a.body, nil
			}
			lastErr = a.err
			launch()
		}
	}
	if lastErr == nil {
		lastErr = errors.New("empty")
	}
	return "", lastErr
}

// tcpReach times a TCP connection to the link's server: -1 when it fails.
func tcpReach(ctx context.Context, l *Link, timeout time.Duration, dns string) int {
	start := time.Now()
	// NyxonFX: a name on Iran's block page fails at once (blockpage.go).
	c, err := dialChecked(ctx, l.Host, l.Port, dns, timeout)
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
//
// publish, when set, gets the pool as it grows (after each batch of full
// tests: the new results over old's), so the app shows the first working
// configs within seconds instead of after the whole refresh.
func refreshPool(ctx context.Context, s Settings, sources []Source, old PoolData, f *fetcher, dns string, publish func(PoolData)) (PoolData, RefreshReport) {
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
	add := func(l *Link) bool {
		if l.UDP() && !QUICSupported {
			return false
		}
		k := l.Key()
		if seen[k] {
			return false
		}
		seen[k] = true
		if l.UDP() {
			udp = append(udp, l)
		} else {
			tcp = append(tcp, l)
		}
		return true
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
		for _, l := range sampleLinks(links, maxPerSource, seen) {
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

	next := PoolData{UpdatedAt: time.Now(), Countries: map[string][]Entry{}}
	var slow []Entry
	// The full tests run in batches; after each one the pool so far is
	// published.
	batch := max(s.Concurrency*2, 16)
	for from := 0; from < len(candidates); from += batch {
		if ctx.Err() != nil {
			break
		}
		part := candidates[from:min(from+batch, len(candidates))]
		results := BatchTest(ctx, part, s.TestURL, s.timeout(), dns, s.Concurrency, true)
		for i, r := range results {
			if r.DelayMS <= 0 {
				continue
			}
			rep.Working++
			if r.DelayMS > s.MaxDelayMS {
				// Slower than the switch limit: kept aside, used only when
				// nothing is under it (slow beats none).
				l := part[i]
				slow = append(slow, Entry{
					URI: l.URI, Name: l.Name, Protocol: l.Protocol, Country: countryOf(r.Country, l.Name),
					DelayMS: r.DelayMS, TestedAt: time.Now(),
				})
				continue
			}
			l := part[i]
			c := countryOf(r.Country, l.Name)
			next.Countries[c] = append(next.Countries[c], Entry{
				URI: l.URI, Name: l.Name, Protocol: l.Protocol, Country: c,
				DelayMS: r.DelayMS, TestedAt: time.Now(),
			})
		}
		if publish != nil && next.Count() > 0 {
			publish(mergePools(old, next, s.PerCountry))
		}
	}
	rep.Kept = trimPool(&next, slow, s.PerCountry)
	return next, rep
}

// trimPool keeps each country's fastest perCountry of p, which holds the
// configs under the switch limit; when it holds none, the slower ones
// (slow) stand in, so the pool is never empty while some configs work.
// It returns how many it kept.
func trimPool(p *PoolData, slow []Entry, perCountry int) int {
	if p.Count() == 0 {
		for _, e := range slow {
			p.Countries[e.Country] = append(p.Countries[e.Country], e)
		}
	}
	kept := 0
	for c, list := range p.Countries {
		sort.SliceStable(list, func(i, j int) bool { return list[i].DelayMS < list[j].DelayMS })
		if len(list) > perCountry {
			list = list[:perCountry]
		}
		p.Countries[c] = list
		kept += len(list)
	}
	return kept
}

// countryOf is the exit country a test found, else the one the name's flag
// names, else "ZZ" (unknown).
func countryOf(tested, name string) string {
	if tested != "" {
		return tested
	}
	if c := FlagCountry(name); c != "" {
		return c
	}
	return "ZZ"
}

// sampleLinks is at most limit of links that seen does not hold yet, each
// key once, chosen at random when there are more; links keeps its order.
func sampleLinks(links []*Link, limit int, seen map[string]bool) []*Link {
	fresh := make([]*Link, 0, min(len(links), limit))
	keys := map[string]bool{}
	for _, l := range links {
		k := l.Key()
		if seen[k] || keys[k] {
			continue
		}
		keys[k] = true
		fresh = append(fresh, l)
	}
	if len(fresh) <= limit {
		return fresh
	}
	rand.Shuffle(len(fresh), func(i, j int) { fresh[i], fresh[j] = fresh[j], fresh[i] })
	return fresh[:limit]
}

// mergePools is fresh's results over old's: a config in both takes its
// fresh test, the rest of old stays until the refresh ends; each country
// keeps its fastest perCountry.
func mergePools(old, fresh PoolData, perCountry int) PoolData {
	out := PoolData{UpdatedAt: fresh.UpdatedAt, Countries: map[string][]Entry{}}
	seen := map[string]bool{}
	for c, list := range fresh.Countries {
		for _, e := range list {
			seen[e.URI] = true
			out.Countries[c] = append(out.Countries[c], e)
		}
	}
	for c, list := range old.Countries {
		for _, e := range list {
			if !seen[e.URI] {
				out.Countries[c] = append(out.Countries[c], e)
			}
		}
	}
	for c, list := range out.Countries {
		sort.SliceStable(list, func(i, j int) bool { return list[i].DelayMS < list[j].DelayMS })
		if len(list) > perCountry {
			list = list[:perCountry]
		}
		out.Countries[c] = list
	}
	return out
}
