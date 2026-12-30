// Package publicbox runs public configs (VLESS, VMess, Trojan, Shadowsocks,
// Hysteria2, TUIC) with sing-box: a mixed (SOCKS5 and HTTP) inbound on
// 127.0.0.1 with a random user and password, and the chosen config as the
// only outbound. The Android VPN's tun2socks (hev-socks5-tunnel) points at
// that inbound. Switching to another config restarts sing-box on the same
// port, so the VPN and its tunnel never restart.
package publicbox

import (
	"bufio"
	"context"
	"crypto/rand"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"net"
	"net/http"
	"strings"
	"sync"
	"time"

	box "github.com/sagernet/sing-box"
	"github.com/sagernet/sing-box/adapter"
	"github.com/sagernet/sing-box/common/urltest"
	"github.com/sagernet/sing-box/option"
	sjson "github.com/sagernet/sing/common/json"
	M "github.com/sagernet/sing/common/metadata"
	N "github.com/sagernet/sing/common/network"
)

// DefaultTestURL answers 204 with nothing: a delay test's target.
const DefaultTestURL = "https://www.gstatic.com/generate_204"

// TraceURL answers with the visitor's country (loc=XX).
const TraceURL = "https://www.cloudflare.com/cdn-cgi/trace"

const proxyTag = "proxy"

// instance is one running sing-box and the outbound to dial through.
type instance struct {
	box      *box.Box
	outbound adapter.Outbound
	cancel   context.CancelFunc
}

func (i *instance) close() {
	if i == nil {
		return
	}
	done := make(chan struct{})
	go func() {
		_ = i.box.Close()
		close(done)
	}()
	select {
	case <-done:
	case <-time.After(5 * time.Second):
	}
	i.cancel()
}

// buildOptions is sing-box's configuration: the outbound, and the inbound
// when listen is not nil.
func buildOptions(outbound map[string]any, listen *inboundSpec, dnsServer string) map[string]any {
	ob := map[string]any{}
	for k, v := range outbound {
		ob[k] = v
	}
	ob["tag"] = proxyTag
	if dnsServer == "" {
		dnsServer = "1.1.1.1"
	}
	o := map[string]any{
		"log": map[string]any{"disabled": true},
		"dns": map[string]any{
			"servers": []any{map[string]any{"type": "udp", "tag": "dns", "server": dnsServer}},
		},
		"outbounds": []any{},
		"route": map[string]any{
			"final":                   proxyTag,
			"default_domain_resolver": map[string]any{"server": "dns", "strategy": "prefer_ipv4"},
		},
	}
	// NyxonFX Multi-Hop (chain.go): the exit dials through the entry.
	entry := splitChain(ob)
	var endpoints, outbounds []any
	for _, x := range []map[string]any{entry, ob} {
		if x == nil {
			continue
		}
		if isEndpoint(x) { // NyxonFX: WireGuard (wireguard.go)
			endpoints = append(endpoints, x)
		} else {
			outbounds = append(outbounds, x)
		}
	}
	o["outbounds"] = append([]any{}, outbounds...)
	if len(endpoints) > 0 {
		o["endpoints"] = endpoints
	}
	if listen != nil {
		o["inbounds"] = []any{map[string]any{
			"type":        "mixed",
			"tag":         "in",
			"listen":      "127.0.0.1",
			"listen_port": listen.port,
			"users":       []any{map[string]any{"username": listen.user, "password": listen.password}},
		}}
		if listen.saver {
			applySaver(o) // NyxonFX Data Saver (saver.go)
		}
	}
	return o
}

type inboundSpec struct {
	port           int
	user, password string
	// saver: the engine's own runner, which takes Data Saver's rules and
	// counters (saver.go); tests and the front hop do not.
	saver bool
}

// startInstance runs sing-box with outbound (and the inbound, when listen
// is set) and answers once it is started.
func startInstance(outbound map[string]any, listen *inboundSpec, dnsServer string) (*instance, error) {
	raw, err := json.Marshal(buildOptions(outbound, listen, dnsServer))
	if err != nil {
		return nil, err
	}
	ctx, cancel := context.WithCancel(boxContext(context.Background()))
	opts, err := sjson.UnmarshalExtendedContext[option.Options](ctx, raw)
	if err != nil {
		cancel()
		return nil, fmt.Errorf("config: %w", err)
	}
	var b *box.Box
	err = safely(func() error {
		var e error
		b, e = box.New(box.Options{Options: opts, Context: ctx})
		return e
	})
	if err != nil {
		cancel()
		return nil, fmt.Errorf("config: %w", err)
	}
	if listen != nil && listen.saver {
		trackSaver(b.Router())
	}
	if err := safely(b.Start); err != nil {
		_ = b.Close()
		cancel()
		return nil, err
	}
	ob, ok := b.Outbound().Outbound(proxyTag)
	if !ok {
		_ = b.Close()
		cancel()
		return nil, errors.New("no outbound")
	}
	return &instance{box: b, outbound: ob, cancel: cancel}, nil
}

// safely runs f, turning a panic in sing-box into an error.
func safely(f func() error) (err error) {
	defer func() {
		if r := recover(); r != nil {
			err = fmt.Errorf("sing-box: %v", r)
		}
	}()
	return f()
}

// urlDelay times a request to testURL through dialer, in milliseconds.
func urlDelay(ctx context.Context, dialer N.Dialer, testURL string, timeout time.Duration) (int, error) {
	if testURL == "" {
		testURL = DefaultTestURL
	}
	ctx, cancel := context.WithTimeout(ctx, timeout)
	defer cancel()
	var ms uint16
	err := safely(func() error {
		var e error
		ms, e = urltest.URLTest(ctx, testURL, dialer)
		return e
	})
	if err != nil {
		return -1, err
	}
	if ms == 0 {
		ms = 1
	}
	return int(ms), nil
}

// httpThrough is an HTTP client whose connections go through dialer.
func httpThrough(dialer N.Dialer, timeout time.Duration) *http.Client {
	return &http.Client{
		Timeout: timeout,
		Transport: &http.Transport{
			DialContext: func(ctx context.Context, network, addr string) (net.Conn, error) {
				return dialer.DialContext(ctx, network, M.ParseSocksaddr(addr))
			},
			ForceAttemptHTTP2:   true,
			TLSHandshakeTimeout: timeout,
			DisableKeepAlives:   true,
		},
	}
}

// exitCountry asks Cloudflare, through dialer, which country the traffic
// leaves from: a two-letter code, or "".
func exitCountry(ctx context.Context, dialer N.Dialer, timeout time.Duration) string {
	ctx, cancel := context.WithTimeout(ctx, timeout)
	defer cancel()
	req, err := http.NewRequestWithContext(ctx, http.MethodGet, TraceURL, nil)
	if err != nil {
		return ""
	}
	resp, err := httpThrough(dialer, timeout).Do(req)
	if err != nil {
		return ""
	}
	defer resp.Body.Close()
	return parseTrace(io.LimitReader(resp.Body, 8<<10))
}

func parseTrace(r io.Reader) string {
	s := bufio.NewScanner(r)
	for s.Scan() {
		if v, ok := strings.CutPrefix(strings.TrimSpace(s.Text()), "loc="); ok {
			v = strings.ToUpper(strings.TrimSpace(v))
			if len(v) == 2 && v != "XX" && v != "T1" {
				return v
			}
		}
	}
	return ""
}

// TestResult is one config's standalone test.
type TestResult struct {
	DelayMS int    `json:"delay_ms"` // -1: failed
	Country string `json:"country,omitempty"`
	Error   string `json:"error,omitempty"`
}

// Test runs link on its own (no inbound) and times a request through it;
// with country, it also asks where the traffic leaves from.
func Test(ctx context.Context, link *Link, testURL string, timeout time.Duration, dnsServer string, country bool) TestResult {
	// NyxonFX: a server name on Iran's block page fails at once (blockpage.go).
	if blockedName(ctx, link, dnsServer, timeout) {
		return TestResult{DelayMS: -1, Error: errBlockPage.Error()}
	}
	inst, err := startInstance(link.Outbound, nil, dnsServer)
	if err != nil {
		return TestResult{DelayMS: -1, Error: err.Error()}
	}
	defer inst.close()
	ms, err := urlDelay(ctx, inst.outbound, testURL, timeout)
	if err != nil {
		return TestResult{DelayMS: -1, Error: err.Error()}
	}
	r := TestResult{DelayMS: ms}
	if country {
		r.Country = exitCountry(ctx, inst.outbound, timeout)
	}
	return r
}

// BatchTest tests links, at most concurrency at a time, in their order.
func BatchTest(ctx context.Context, links []*Link, testURL string, timeout time.Duration, dnsServer string, concurrency int, country bool) []TestResult {
	if concurrency < 1 {
		concurrency = 1
	}
	out := make([]TestResult, len(links))
	sem := make(chan struct{}, concurrency)
	var wg sync.WaitGroup
	for i, l := range links {
		if ctx.Err() != nil {
			out[i] = TestResult{DelayMS: -1, Error: "cancelled"}
			continue
		}
		wg.Add(1)
		sem <- struct{}{}
		go func() {
			defer wg.Done()
			defer func() { <-sem }()
			out[i] = Test(ctx, l, testURL, timeout, dnsServer, country)
		}()
	}
	wg.Wait()
	return out
}

func randomToken(n int) string {
	b := make([]byte, n)
	_, _ = rand.Read(b)
	return hex.EncodeToString(b)
}

// freePort is a TCP port on 127.0.0.1 that is free now.
func freePort() (int, error) {
	l, err := net.Listen("tcp", "127.0.0.1:0")
	if err != nil {
		return 0, err
	}
	defer l.Close()
	return l.Addr().(*net.TCPAddr).Port, nil
}

// Runner keeps one config running behind the local inbound. Its port,
// user and password stay the same for its life, across Switch.
type Runner struct {
	mu       sync.Mutex
	spec     inboundSpec
	inst     *instance
	link     *Link
	started  time.Time
	resolver func() string
}

// NewRunner picks the inbound's port and credentials. dns answers the DNS
// server sing-box resolves server names with.
func NewRunner(dns func() string) (*Runner, error) {
	port, err := freePort()
	if err != nil {
		return nil, err
	}
	if dns == nil {
		dns = func() string { return "1.1.1.1" }
	}
	return &Runner{
		spec:     inboundSpec{port: port, user: randomToken(8), password: randomToken(16), saver: true},
		resolver: dns,
	}, nil
}

// Address is where the inbound listens and its credentials.
func (r *Runner) Address() (addr, user, password string) {
	return fmt.Sprintf("127.0.0.1:%d", r.spec.port), r.spec.user, r.spec.password
}

// Start runs link, replacing the config running now, on the same port.
// On failure nothing runs (the old config was already stopped: the port
// can be held by one only).
func (r *Runner) Start(link *Link) error {
	r.mu.Lock()
	defer r.mu.Unlock()
	if r.inst != nil {
		r.inst.close()
		r.inst = nil
		r.link = nil
	}
	var inst *instance
	var err error
	// The port was just released: a moment's retry covers a socket that is
	// still closing.
	for attempt := 0; attempt < 3; attempt++ {
		inst, err = startInstance(link.Outbound, &r.spec, r.resolver())
		if err == nil || !strings.Contains(err.Error(), "address already in use") {
			break
		}
		time.Sleep(300 * time.Millisecond)
	}
	if err != nil {
		return err
	}
	r.inst, r.link, r.started = inst, link, time.Now()
	return nil
}

// Stop ends the running config.
func (r *Runner) Stop() {
	r.mu.Lock()
	defer r.mu.Unlock()
	r.inst.close()
	r.inst, r.link = nil, nil
}

// Current is the running config, or nil.
func (r *Runner) Current() *Link {
	r.mu.Lock()
	defer r.mu.Unlock()
	return r.link
}

func (r *Runner) dialer() N.Dialer {
	r.mu.Lock()
	defer r.mu.Unlock()
	if r.inst == nil {
		return nil
	}
	return r.inst.outbound
}

// Delay times a request through the running config.
func (r *Runner) Delay(ctx context.Context, testURL string, timeout time.Duration) (int, error) {
	d := r.dialer()
	if d == nil {
		return -1, errors.New("not running")
	}
	return urlDelay(ctx, d, testURL, timeout)
}

// Country asks where the running config's traffic leaves from.
func (r *Runner) Country(ctx context.Context, timeout time.Duration) string {
	d := r.dialer()
	if d == nil {
		return ""
	}
	return exitCountry(ctx, d, timeout)
}

// HTTPClient goes through the running config, or nil when none runs.
func (r *Runner) HTTPClient(timeout time.Duration) *http.Client {
	d := r.dialer()
	if d == nil {
		return nil
	}
	return httpThrough(d, timeout)
}
