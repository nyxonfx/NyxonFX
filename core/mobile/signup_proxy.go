package mobile

// NyxonFX: the sign-up pages' proxy. Mozilla's account pages (and other
// sign-up pages) are filtered in Iran, and the app's own process is outside
// its VPN, so the in-app browser reaches them through a public config: the
// one the VPN runs, else the Firefox front hop's, else the pool's best
// started for the page. A plain HTTP CONNECT proxy on loopback, armed only
// while the page is open (SignupProxyOpen ... SignupProxyClose), and only
// to port 443. The user fills the pages themselves: nothing is automated.
//
// When the page does not load, SignupProxyNext moves the page to the next
// fastest config of the pool that answers its test (the ones tried for this
// page are skipped), even while the VPN runs another config: the page's own
// config then carries it.

import (
	"bufio"
	"context"
	"errors"
	"io"
	"net"
	"net/http"
	"sync"
	"sync/atomic"
	"time"

	"github.com/armanlife/arman-vpn-client/core/internal/logx"
	"github.com/armanlife/arman-vpn-client/core/internal/publicbox"
)

var (
	signupMu     sync.Mutex
	signupLn     net.Listener
	signupArmed  atomic.Bool
	signupRunner *publicbox.Runner // started for the page, when nothing ran
	// signupTried holds the keys of the configs tried for the open page
	// (SignupProxyNext skips them); cleared when the page closes.
	signupTried = map[string]bool{}
)

// signupDial is how the proxy connects: the VPN's config, the front hop's,
// or the page's own.
func signupDial(ctx context.Context, addr string) (net.Conn, error) {
	// The page's own config first: SignupProxyNext started it because the
	// others did not load the page.
	signupMu.Lock()
	own := signupRunner
	signupMu.Unlock()
	if own != nil && own.Current() != nil {
		return own.DialContext(ctx, "tcp", addr)
	}
	if m, err := publicEngine(); err == nil && m.Running() {
		return m.DialContext(ctx, "tcp", addr)
	}
	hopMu.Lock()
	hop := hopRunner
	hopMu.Unlock()
	if hop != nil && hop.Current() != nil {
		return hop.DialContext(ctx, "tcp", addr)
	}
	return nil, errors.New("no public config runs")
}

// signupStartOwn runs the pool's best config for the page when no config
// runs; false when the pool has none that starts.
func signupStartOwn() bool {
	m, err := publicEngine()
	if err != nil {
		return false
	}
	if m.Running() {
		return true
	}
	hopMu.Lock()
	hop := hopRunner
	hopMu.Unlock()
	if hop != nil && hop.Current() != nil {
		return true
	}
	signupMu.Lock()
	defer signupMu.Unlock()
	if signupRunner != nil && signupRunner.Current() != nil {
		return true
	}
	return signupStartLocked(m)
}

// signupStartLocked starts the page's own config: the pool's fastest that
// was not tried for this page and answers its test, up to signupTries of
// them. Called with signupMu held.
func signupStartLocked(m *publicbox.Manager) bool {
	port, err := publicbox.FreePort()
	if err != nil {
		return false
	}
	r := publicbox.NewHopRunner(port, publicbox.RandomToken(8), publicbox.RandomToken(16), m.DNS)
	s := m.Settings()
	var links []*publicbox.Link
	for _, e := range m.Pool().Best("") {
		l, err := publicbox.ParseLink(e.URI)
		if err != nil {
			continue
		}
		links = append(links, l)
	}
	for _, l := range signupCandidates(links, signupTried, signupTries) {
		signupTried[l.Key()] = true
		ctx, cancel := context.WithTimeout(context.Background(), signupTestTimeout)
		t := publicbox.Test(ctx, l, s.TestURL, signupTestTimeout, m.DNS(), false)
		cancel()
		if t.DelayMS <= 0 {
			continue
		}
		if r.Start(l) == nil {
			signupRunner = r
			logx.Info("sign-up proxy config=%s delay_ms=%d", l.Protocol, t.DelayMS)
			return true
		}
	}
	return false
}

// signupCandidates are the links (fastest first) the page may still try:
// those whose key is not in tried, at most max of them.
func signupCandidates(links []*publicbox.Link, tried map[string]bool, max int) []*publicbox.Link {
	var out []*publicbox.Link
	seen := map[string]bool{}
	for _, l := range links {
		if len(out) >= max {
			break
		}
		k := l.Key()
		if tried[k] || seen[k] {
			continue
		}
		seen[k] = true
		out = append(out, l)
	}
	return out
}

// signupTries bounds the pool's configs tested for the sign-up page;
// signupTestTimeout bounds one test.
const (
	signupTries       = 8
	signupTestTimeout = 6 * time.Second
)

// SignupProxyOpen arms the proxy (starting it on the first call) and
// answers its address ("127.0.0.1:port"), or "" when no public config can
// carry it: the page then opens directly.
func SignupProxyOpen() string {
	if !signupStartOwn() {
		return ""
	}
	signupMu.Lock()
	defer signupMu.Unlock()
	if signupLn == nil {
		ln, err := net.Listen("tcp", "127.0.0.1:0")
		if err != nil {
			logx.Error("sign-up proxy err=%s", logx.Err(err))
			return ""
		}
		signupLn = ln
		go signupServe(ln)
	}
	signupArmed.Store(true)
	return signupLn.Addr().String()
}

// SignupProxyNext moves the open page to another config: the page's own
// config (if any) is dropped, and the pool's next fastest that was not
// tried for this page and answers its test starts and carries the page,
// even while the VPN or the front hop runs another one. Answers the proxy's
// address, or "" when no other config answers (the page keeps its route).
func SignupProxyNext() string {
	m, err := publicEngine()
	if err != nil {
		return ""
	}
	signupMu.Lock()
	old := signupRunner
	signupRunner = nil
	if old != nil {
		if l := old.Current(); l != nil {
			signupTried[l.Key()] = true
		}
	} else if m.Running() {
		// The VPN's config carried the page: skip it too.
		if l, err := publicbox.ParseLink(m.Status().URI); err == nil {
			signupTried[l.Key()] = true
		}
	}
	ok := signupStartLocked(m)
	signupMu.Unlock()
	if old != nil {
		old.Stop()
	}
	if !ok {
		return ""
	}
	return SignupProxyOpen()
}

// SignupProxyClose disarms the proxy and ends the page's own config.
func SignupProxyClose() {
	signupArmed.Store(false)
	signupMu.Lock()
	r := signupRunner
	signupRunner = nil
	signupTried = map[string]bool{}
	signupMu.Unlock()
	if r != nil {
		r.Stop()
	}
}

func signupServe(ln net.Listener) {
	for {
		c, err := ln.Accept()
		if err != nil {
			return
		}
		go signupHandle(c)
	}
}

func signupHandle(c net.Conn) {
	defer c.Close()
	_ = c.SetDeadline(time.Now().Add(20 * time.Second))
	br := bufio.NewReader(c)
	req, err := http.ReadRequest(br)
	if err != nil {
		return
	}
	_, port, err := net.SplitHostPort(req.Host)
	if !signupArmed.Load() || req.Method != http.MethodConnect || err != nil || port != "443" {
		_, _ = io.WriteString(c, "HTTP/1.1 403 Forbidden\r\nContent-Length: 0\r\n\r\n")
		return
	}
	ctx, cancel := context.WithTimeout(context.Background(), 15*time.Second)
	up, err := signupDial(ctx, req.Host)
	cancel()
	if err != nil {
		_, _ = io.WriteString(c, "HTTP/1.1 502 Bad Gateway\r\nContent-Length: 0\r\n\r\n")
		return
	}
	defer up.Close()
	if _, err := io.WriteString(c, "HTTP/1.1 200 Connection Established\r\n\r\n"); err != nil {
		return
	}
	_ = c.SetDeadline(time.Time{})
	if n := br.Buffered(); n > 0 {
		b, _ := br.Peek(n)
		if _, err := up.Write(b); err != nil {
			return
		}
	}
	done := make(chan struct{}, 2)
	go func() { _, _ = io.Copy(up, c); done <- struct{}{} }()
	go func() { _, _ = io.Copy(c, up); done <- struct{}{} }()
	<-done
}
