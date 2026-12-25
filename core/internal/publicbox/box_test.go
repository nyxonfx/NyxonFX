package publicbox

import (
	"context"
	"encoding/json"
	"fmt"
	"io"
	"net"
	"net/http"
	"net/http/httptest"
	"strings"
	"testing"
	"time"

	box "github.com/sagernet/sing-box"
	"github.com/sagernet/sing-box/adapter/certificate"
	"github.com/sagernet/sing-box/adapter/endpoint"
	"github.com/sagernet/sing-box/adapter/inbound"
	"github.com/sagernet/sing-box/adapter/outbound"
	"github.com/sagernet/sing-box/adapter/service"
	"github.com/sagernet/sing-box/dns"
	"github.com/sagernet/sing-box/dns/transport/local"
	"github.com/sagernet/sing-box/option"
	"github.com/sagernet/sing-box/protocol/direct"
	"github.com/sagernet/sing-box/protocol/shadowsocks"
	sjson "github.com/sagernet/sing/common/json"
	"golang.org/x/net/proxy"
)

// ssServer runs a Shadowsocks server (sing-box) on loopback: a public
// config the tests can reach without the internet.
func ssServer(t *testing.T) (port int, password string) {
	t.Helper()
	port, err := freePort()
	if err != nil {
		t.Fatal(err)
	}
	password = "test-password"
	in := inbound.NewRegistry()
	shadowsocks.RegisterInbound(in)
	out := outbound.NewRegistry()
	direct.RegisterOutbound(out)
	dnsTransports := dns.NewTransportRegistry()
	local.RegisterTransport(dnsTransports)
	ctx := box.Context(context.Background(), in, out, endpoint.NewRegistry(),
		dnsTransports, service.NewRegistry(), certificate.NewRegistry())
	raw := fmt.Sprintf(`{"log":{"disabled":true},"inbounds":[{"type":"shadowsocks","listen":"127.0.0.1","listen_port":%d,"method":"aes-128-gcm","password":%q}],"outbounds":[{"type":"direct"}]}`, port, password)
	opts, err := sjson.UnmarshalExtendedContext[option.Options](ctx, []byte(raw))
	if err != nil {
		t.Fatal(err)
	}
	b, err := box.New(box.Options{Options: opts, Context: ctx})
	if err != nil {
		t.Fatal(err)
	}
	if err := b.Start(); err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = b.Close() })
	return port, password
}

func ssLink(t *testing.T, port int, password, name string) *Link {
	l, err := ParseLink(fmt.Sprintf("ss://aes-128-gcm:%s@127.0.0.1:%d#%s", password, port, name))
	if err != nil {
		t.Fatal(err)
	}
	return l
}

func getThroughSocks(t *testing.T, r *Runner, target string) string {
	t.Helper()
	addr, user, pw := r.Address()
	d, err := proxy.SOCKS5("tcp", addr, &proxy.Auth{User: user, Password: pw}, proxy.Direct)
	if err != nil {
		t.Fatal(err)
	}
	c := &http.Client{Timeout: 5 * time.Second, Transport: &http.Transport{
		DialContext: func(ctx context.Context, network, a string) (net.Conn, error) { return d.Dial(network, a) },
	}}
	resp, err := c.Get(target)
	if err != nil {
		t.Fatal(err)
	}
	defer resp.Body.Close()
	b, _ := io.ReadAll(resp.Body)
	return string(b)
}

func TestRunnerEndToEnd(t *testing.T) {
	web := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, _ *http.Request) {
		_, _ = io.WriteString(w, "hello")
	}))
	defer web.Close()
	port, pw := ssServer(t)

	r, err := NewRunner(func() string { return "127.0.0.1" })
	if err != nil {
		t.Fatal(err)
	}
	defer r.Stop()
	addr, _, _ := r.Address()
	if err := r.Start(ssLink(t, port, pw, "one")); err != nil {
		t.Fatal(err)
	}
	if got := getThroughSocks(t, r, web.URL); got != "hello" {
		t.Fatalf("got %q", got)
	}
	ms, err := r.Delay(context.Background(), web.URL, 5*time.Second)
	if err != nil || ms <= 0 {
		t.Fatalf("delay %d %v", ms, err)
	}

	// A switch keeps the address.
	if err := r.Start(ssLink(t, port, pw, "two")); err != nil {
		t.Fatal(err)
	}
	if a, _, _ := r.Address(); a != addr {
		t.Fatalf("address moved: %s -> %s", addr, a)
	}
	if r.Current().Name != "two" {
		t.Fatal("not switched")
	}
	if got := getThroughSocks(t, r, web.URL); got != "hello" {
		t.Fatalf("after switch %q", got)
	}

	// Wrong credentials are refused.
	d, _ := proxy.SOCKS5("tcp", addr, &proxy.Auth{User: "x", Password: "y"}, proxy.Direct)
	if c, err := d.Dial("tcp", strings.TrimPrefix(web.URL, "http://")); err == nil {
		c.Close()
		t.Fatal("wrong password accepted")
	}

	r.Stop()
	if r.Current() != nil {
		t.Fatal("still running")
	}
	if _, err := r.Delay(context.Background(), web.URL, time.Second); err == nil {
		t.Fatal("delay while stopped")
	}
}

func TestStandaloneAndBatch(t *testing.T) {
	web := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, _ *http.Request) {
		w.WriteHeader(http.StatusNoContent)
	}))
	defer web.Close()
	port, pw := ssServer(t)
	good := ssLink(t, port, pw, "good")
	bad := ssLink(t, port, "wrong", "bad")
	deadPort, _ := freePort()
	dead := ssLink(t, deadPort, pw, "dead")
	res := BatchTest(context.Background(), []*Link{good, bad, dead}, web.URL, 3*time.Second, "127.0.0.1", 2, false)
	if res[0].DelayMS <= 0 {
		t.Fatalf("good failed: %+v", res[0])
	}
	if res[1].DelayMS > 0 || res[2].DelayMS > 0 {
		t.Fatalf("bad passed: %+v %+v", res[1], res[2])
	}
}

func TestManagerSettingsAndPersistence(t *testing.T) {
	dir := t.TempDir()
	m := NewManager(dir)
	if !m.Settings().AutoSwitch {
		t.Fatal("default auto switch")
	}
	if _, err := m.SetSettings([]byte(`{"auto_switch":false,"max_delay_ms":500}`)); err != nil {
		t.Fatal(err)
	}
	m2 := NewManager(dir)
	s := m2.Settings()
	if s.AutoSwitch || s.MaxDelayMS != 500 || s.CheckIntervalSec != 30 {
		t.Fatalf("%+v", s)
	}
	if err := savePool(dir, PoolData{UpdatedAt: time.Now(), Countries: map[string][]Entry{"DE": {{URI: "x", DelayMS: 9}}}}); err != nil {
		t.Fatal(err)
	}
	if NewManager(dir).Pool().Count() != 1 {
		t.Fatal("pool not loaded")
	}
	st, _ := json.Marshal(m2.Status())
	if !strings.Contains(string(st), `"running":false`) {
		t.Fatal(string(st))
	}
}

func TestManagerSwitchesAway(t *testing.T) {
	web := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, _ *http.Request) {
		w.WriteHeader(http.StatusNoContent)
	}))
	defer web.Close()
	port, pw := ssServer(t)
	deadPort, _ := freePort()
	dir := t.TempDir()
	m := NewManager(dir)
	m.SetDNS([]string{"127.0.0.1"})
	m.dns.probe = func(string) bool { return true }
	if _, err := m.SetSettings([]byte(fmt.Sprintf(`{"test_url":%q,"fail_checks":1,"cooldown_sec":0,"test_timeout_ms":2000}`, web.URL))); err != nil {
		t.Fatal(err)
	}
	good := ssLink(t, port, pw, "good")
	m.pool = PoolData{Countries: map[string][]Entry{"DE": {{URI: good.URI, Name: "good", DelayMS: 10}}}}
	dead := ssLink(t, deadPort, pw, "dead")
	if err := m.Start(dead); err != nil {
		t.Fatal(err)
	}
	defer m.Stop()
	m.check(context.Background())
	st := m.Status()
	if !st.Running || st.Name != "good" || st.Switches != 1 || !st.Auto {
		t.Fatalf("%+v", st)
	}
}
