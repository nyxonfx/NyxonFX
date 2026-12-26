package mobile

// NyxonFX: the sign-up pages' proxy. Mozilla's account pages (and other
// sign-up pages) are filtered in Iran, and the app's own process is outside
// its VPN, so the in-app browser reaches them through a public config: the
// one the VPN runs, else the Firefox front hop's, else the pool's best
// started for the page. A plain HTTP CONNECT proxy on loopback, armed only
// while the page is open (SignupProxyOpen ... SignupProxyClose), and only
// to port 443. The user fills the pages themselves: nothing is automated.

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
)

// signupDial is how the proxy connects: the VPN's config, the front hop's,
// or the page's own.
func signupDial(ctx context.Context, addr string) (net.Conn, error) {
	if m, err := publicEngine(); err == nil && m.Running() {
		return m.DialContext(ctx, "tcp", addr)
	}
	hopMu.Lock()
	hop := hopRunner
	hopMu.Unlock()
	if hop != nil && hop.Current() != nil {
		return hop.DialContext(ctx, "tcp", addr)
	}
	signupMu.Lock()
	r := signupRunner
	signupMu.Unlock()
	if r != nil && r.Current() != nil {
		return r.DialContext(ctx, "tcp", addr)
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
	port, err := publicbox.FreePort()
	if err != nil {
		return false
	}
	r := publicbox.NewHopRunner(port, publicbox.RandomToken(8), publicbox.RandomToken(16), m.DNS)
	// NyxonFX: the pool's fastest configs, each tested first (a pool entry
	// can have died since its last test), up to signupTries of them.
	s := m.Settings()
	tried := 0
	for _, e := range m.Pool().Best("") {
		if tried >= signupTries {
			break
		}
		l, err := publicbox.ParseLink(e.URI)
		if err != nil {
			continue
		}
		tried++
		ctx, cancel := context.WithTimeout(context.Background(), signupTestTimeout)
		t := publicbox.Test(ctx, l, s.TestURL, signupTestTimeout, m.DNS(), false)
		cancel()
		if t.DelayMS <= 0 {
			continue
		}
		if r.Start(l) == nil {
			signupRunner = r
			return true
		}
	}
	return false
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

// SignupProxyClose disarms the proxy and ends the page's own config.
func SignupProxyClose() {
	signupArmed.Store(false)
	signupMu.Lock()
	r := signupRunner
	signupRunner = nil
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
