package mobile

// NyxonFX: public configs (VLESS, VMess, Trojan, Shadowsocks, Hysteria2,
// TUIC) through sing-box (internal/publicbox). The app's PublicVpnService
// (Kotlin) runs the VPN with hev-socks5-tunnel pointed at publicbox's local
// inbound; switching configs restarts sing-box only, on the same port, so
// the VPN and its tunnel stay up. Independent of the Firefox (Mozilla) daemon
// above: neither needs the other.
//
// gomobile passes only simple types: lists and objects travel as JSON.

import (
	"context"
	"encoding/json"
	"errors"
	"os"
	"path/filepath"
	"strings"
	"sync"
	"time"

	"github.com/armanlife/arman-vpn-client/core/internal/publicbox"
	"github.com/armanlife/arman-vpn-client/core/internal/securefile"
)

var (
	publicMu      sync.Mutex
	publicManager *publicbox.Manager
	publicDir     string
	publicTunFile string
)

// errNoPublicInit is the error before PublicInit.
var errNoPublicInit = errors.New("public configs: PublicInit was not called")

func publicEngine() (*publicbox.Manager, error) {
	publicMu.Lock()
	defer publicMu.Unlock()
	if publicManager == nil {
		return nil, errNoPublicInit
	}
	return publicManager, nil
}

// PublicInit sets the data folder (the app's, where the pool and settings
// are kept) and the phone's DNS servers (comma separated; 1.1.1.1 and
// 8.8.8.8 follow them). Called again, it only updates the DNS servers.
func PublicInit(dataDir, dnsServers string) error {
	publicMu.Lock()
	defer publicMu.Unlock()
	if publicManager == nil {
		if err := os.MkdirAll(dataDir, 0o700); err != nil {
			return err
		}
		if err := useAndroidRoots(dataDir); err != nil {
			return err
		}
		publicDir = dataDir
		publicTunFile = filepath.Join(dataDir, "public-tun2socks.yml")
		publicManager = publicbox.NewManager(dataDir)
		saverSetup(dataDir) // NyxonFX Data Saver (saver.go)
	}
	var list []string
	for _, s := range strings.Split(dnsServers, ",") {
		if s = strings.TrimSpace(s); s != "" {
			list = append(list, s)
		}
	}
	publicManager.SetDNS(list)
	return nil
}

// publicLink reads a share link, or else a sing-box outbound in JSON (the
// app's PublicConfig.toSingBoxOutbound) for a link the core cannot read.
func publicLink(uri, outboundJSON string) (*publicbox.Link, error) {
	l, err := publicbox.ParseLink(uri)
	if err == nil {
		return l, nil
	}
	if strings.TrimSpace(outboundJSON) == "" {
		return nil, err
	}
	var ob map[string]any
	if jerr := json.Unmarshal([]byte(outboundJSON), &ob); jerr != nil {
		return nil, err
	}
	delete(ob, "tag")
	name, _ := ob["server"].(string)
	t, _ := ob["type"].(string)
	return &publicbox.Link{URI: uri, Protocol: t, Name: name, Host: name, Outbound: ob}, nil
}

// PublicStart runs the config uri (outboundJSON stands in when the core
// cannot read the link), replacing the one running.
func PublicStart(uri, outboundJSON string) error {
	m, err := publicEngine()
	if err != nil {
		return err
	}
	l, err := publicLink(uri, outboundJSON)
	if err != nil {
		return err
	}
	return m.Start(l)
}

// PublicStartAuto runs the pool's best config, in country first ("" for
// the settings' country, or the fastest anywhere). With an empty pool it
// fetches the public sources first, which may take a minute or two.
func PublicStartAuto(country string) error {
	m, err := publicEngine()
	if err != nil {
		return err
	}
	ctx, cancel := context.WithTimeout(context.Background(), 4*time.Minute)
	defer cancel()
	return m.StartAuto(ctx, strings.ToUpper(strings.TrimSpace(country)))
}

// PublicStop ends the running config.
func PublicStop() {
	if m, err := publicEngine(); err == nil {
		m.Stop()
	}
	publicMu.Lock()
	file := publicTunFile
	publicMu.Unlock()
	if file != "" {
		_ = os.Remove(file)
	}
}

// PublicRunning reports whether a public config runs.
func PublicRunning() bool {
	m, err := publicEngine()
	return err == nil && m.Running()
}

// PublicTunConfig writes hev-socks5-tunnel's configuration for the public
// configs' local inbound and answers its path. The inbound keeps its port
// across switches, so the tunnel is set up once per VPN.
func PublicTunConfig(mtu int32) (string, error) {
	m, err := publicEngine()
	if err != nil {
		return "", err
	}
	addr, user, password, err := m.Address()
	if err != nil {
		return "", err
	}
	if mtu <= 0 {
		mtu = 1500
	}
	config, err := tun2socksConfig(mtu, addr, user, password)
	if err != nil {
		return "", err
	}
	publicMu.Lock()
	file := publicTunFile
	publicMu.Unlock()
	if err := securefile.WritePrivate(file, []byte(config)); err != nil {
		return "", err
	}
	return file, nil
}

// PublicDelay tests the running config now: milliseconds, or -1.
func PublicDelay() int32 {
	m, err := publicEngine()
	if err != nil {
		return -1
	}
	ms, err := m.Delay(context.Background())
	if err != nil {
		return -1
	}
	return int32(ms)
}

func publicTestLink(m *publicbox.Manager, uri string, country bool) publicbox.TestResult {
	l, err := publicbox.ParseLink(uri)
	if err != nil {
		return publicbox.TestResult{DelayMS: -1, Error: err.Error()}
	}
	s := m.Settings()
	return publicbox.Test(context.Background(), l, s.TestURL,
		time.Duration(s.TestTimeoutMS)*time.Millisecond, m.DNS(), country)
}

// PublicTest tests one config on its own, through sing-box: milliseconds,
// or -1 when it does not work.
func PublicTest(uri string) int32 {
	m, err := publicEngine()
	if err != nil {
		return -1
	}
	return int32(publicTestLink(m, uri, false).DelayMS)
}

// PublicBatchTest tests the configs in urisJSON (a JSON list of links), a
// few at a time (the settings' concurrency), and answers a JSON list of
// {"delay_ms": n, "error": "..."} in the same order.
func PublicBatchTest(urisJSON string) (string, error) {
	m, err := publicEngine()
	if err != nil {
		return "", err
	}
	var uris []string
	if err := json.Unmarshal([]byte(urisJSON), &uris); err != nil {
		return "", err
	}
	s := m.Settings()
	results := make([]publicbox.TestResult, len(uris))
	var links []*publicbox.Link
	var index []int
	for i, u := range uris {
		l, err := publicbox.ParseLink(u)
		if err != nil {
			results[i] = publicbox.TestResult{DelayMS: -1, Error: err.Error()}
			continue
		}
		links = append(links, l)
		index = append(index, i)
	}
	ctx, cancel := context.WithTimeout(context.Background(), 10*time.Minute)
	defer cancel()
	tested := publicbox.BatchTest(ctx, links, s.TestURL,
		time.Duration(s.TestTimeoutMS)*time.Millisecond, m.DNS(), s.Concurrency, false)
	for j, r := range tested {
		results[index[j]] = r
	}
	b, err := json.Marshal(results)
	return string(b), err
}

// PublicServiceTest fetches well-known services (Gemini, ChatGPT, Claude,
// YouTube, Instagram, Telegram, Google; or the JSON list servicesJSON of
// {"id", "url"}) through the config uri on its own, all at once, each
// within 8 seconds. Answers a JSON list of {"id", "state": ok|blocked|fail,
// "delay_ms", "code", "error"} in the same order.
func PublicServiceTest(uri, servicesJSON string) (string, error) {
	m, err := publicEngine()
	if err != nil {
		return "", err
	}
	l, err := publicbox.ParseLink(uri)
	if err != nil {
		return "", err
	}
	var services []publicbox.Service
	if strings.TrimSpace(servicesJSON) != "" {
		if err := json.Unmarshal([]byte(servicesJSON), &services); err != nil {
			return "", err
		}
	}
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()
	res := publicbox.ServiceTest(ctx, l, services, serviceTimeout, m.DNS())
	b, err := json.Marshal(res)
	return string(b), err
}

// PublicCompatTest is the compatibility test through the config uri on its
// own (publicbox.CompatTest): servicesJSON is a list of {"id", "urls":
// [...], "check"}, optionsJSON {"light", "samples", "slow_ms",
// "timeout_ms", "dns"}. Answers {"route": {...}, "services": [...],
// "tested_at"}; the whole run is bounded to 45 seconds.
func PublicCompatTest(uri, servicesJSON, optionsJSON string) (string, error) {
	m, err := publicEngine()
	if err != nil {
		return "", err
	}
	l, err := publicbox.ParseLink(uri)
	if err != nil {
		return "", err
	}
	var services []publicbox.CompatService
	if err := json.Unmarshal([]byte(servicesJSON), &services); err != nil {
		return "", err
	}
	var o publicbox.CompatOptions
	if strings.TrimSpace(optionsJSON) != "" {
		if err := json.Unmarshal([]byte(optionsJSON), &o); err != nil {
			return "", err
		}
	}
	ctx, cancel := context.WithTimeout(context.Background(), 45*time.Second)
	defer cancel()
	res := publicbox.CompatTest(ctx, l, services, m.Settings().TestURL, m.DNS(), o)
	b, err := json.Marshal(res)
	return string(b), err
}

// serviceTimeout bounds each service of PublicServiceTest.
const serviceTimeout = 8 * time.Second

// PublicPool is the pool as JSON: {"updated_at": ..., "countries":
// {"DE": [{"uri", "name", "protocol", "country", "delay_ms", ...}]}}.
func PublicPool() string {
	m, err := publicEngine()
	if err != nil {
		return `{"countries":{}}`
	}
	b, _ := json.Marshal(m.Pool())
	return string(b)
}

// PublicStatus is what runs, as JSON (publicbox.Status).
func PublicStatus() string {
	m, err := publicEngine()
	if err != nil {
		return `{"running":false}`
	}
	b, _ := json.Marshal(m.Status())
	return string(b)
}

// PublicSettings are the engine's settings as JSON (publicbox.Settings).
func PublicSettings() string {
	m, err := publicEngine()
	if err != nil {
		b, _ := json.Marshal(publicbox.DefaultSettings())
		return string(b)
	}
	b, _ := json.Marshal(m.Settings())
	return string(b)
}

// PublicSetSettings merges the JSON object settingsJSON into the settings,
// saves them, and answers them as they are now.
func PublicSetSettings(settingsJSON string) (string, error) {
	m, err := publicEngine()
	if err != nil {
		return "", err
	}
	s, err := m.SetSettings([]byte(settingsJSON))
	if err != nil {
		return "", err
	}
	b, _ := json.Marshal(s)
	return string(b), nil
}

// PublicRefresh fetches the public sources and tests them again, in the
// background; PublicStatus says when it is done (refreshing) and what it
// found (report).
func PublicRefresh() error {
	m, err := publicEngine()
	if err != nil {
		return err
	}
	go func() {
		ctx, cancel := context.WithTimeout(context.Background(), 10*time.Minute)
		defer cancel()
		_, _ = m.Refresh(ctx)
	}()
	return nil
}

// PublicWireGuardLink reads a WireGuard .conf (Proton VPN, WARP, any
// other WireGuard file) and answers its link (wg://...), which PublicStart, PublicTest and
// the app's list take like any other config. name is shown for it (the
// file's name; empty: its server).
func PublicWireGuardLink(conf, name string) (string, error) {
	l, err := publicbox.WireGuardLink(conf, name)
	if err != nil {
		return "", err
	}
	return l.URI, nil
}

// PublicWireGuardSupported reports whether this build runs WireGuard.
func PublicWireGuardSupported() bool { return publicbox.WireGuardSupported }
