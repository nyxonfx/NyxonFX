package publicbox

import (
	"context"
	"net/http"
	"net/http/httptest"
	"testing"
	"time"
)

func TestClassifyService(t *testing.T) {
	h := http.Header{}
	cf := http.Header{}
	cf.Set("Cf-Mitigated", "challenge")
	for _, c := range []struct {
		code  int
		url   string
		h     http.Header
		body  string
		state string
	}{
		{200, "https://www.youtube.com/", h, "<html>YouTube</html>", ServiceOK},
		{302, "https://x/", h, "", ServiceOK},
		{404, "https://x/", h, "", ServiceOK},
		{403, "https://chatgpt.com/", h, "", ServiceBlocked},
		{451, "https://x/", h, "", ServiceBlocked},
		{403, "https://chatgpt.com/", cf, "", ServiceOK},
		{403, "https://chatgpt.com/", h, "<title>Just a moment...</title>", ServiceOK},
		{200, "https://claude.ai/app-unavailable-in-region", h, "", ServiceBlocked},
		{200, "https://chatgpt.com/", h, `{"detail":{"code":"unsupported_country"}}`, ServiceBlocked},
		{200, "https://gemini.google.com/", h, "Gemini isn\u2019t available in your country yet", ServiceBlocked},
		{502, "https://x/", h, "", ServiceFail},
	} {
		if got := classifyService(c.code, c.url, c.h, c.body); got != c.state {
			t.Errorf("%d %s %q: %s, want %s", c.code, c.url, c.body, got, c.state)
		}
	}
}

func TestServiceTestThroughConfig(t *testing.T) {
	ok := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, _ *http.Request) {
		_, _ = w.Write([]byte("hello"))
	}))
	defer ok.Close()
	geo := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, _ *http.Request) {
		w.WriteHeader(http.StatusForbidden)
	}))
	defer geo.Close()
	dead := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		<-r.Context().Done()
	}))
	defer dead.Close()
	port, pw := ssServer(t)
	link := ssLink(t, port, pw, "good")
	services := []Service{{"a", ok.URL}, {"b", geo.URL}, {"c", dead.URL}}
	start := time.Now()
	res := ServiceTest(context.Background(), link, services, 2*time.Second, "127.0.0.1")
	if time.Since(start) > 6*time.Second {
		t.Fatalf("not in parallel: %s", time.Since(start))
	}
	if res[0].State != ServiceOK || res[0].DelayMS <= 0 || res[0].Code != 200 {
		t.Fatalf("ok: %+v", res[0])
	}
	if res[1].State != ServiceBlocked || res[1].Code != 403 {
		t.Fatalf("blocked: %+v", res[1])
	}
	if res[2].State != ServiceFail || res[2].DelayMS != -1 {
		t.Fatalf("fail: %+v", res[2])
	}
	// A config that does not work fails every service.
	bad := ssLink(t, port, "wrong", "bad")
	res = ServiceTest(context.Background(), bad, services[:1], 2*time.Second, "127.0.0.1")
	if res[0].State != ServiceFail {
		t.Fatalf("bad config: %+v", res[0])
	}
}

func TestCompatSummarize(t *testing.T) {
	ok := CompatDest{State: ServiceOK, DelayMS: 120}
	slow := CompatDest{State: ServiceOK, DelayMS: 2400}
	dead := CompatDest{State: ServiceFail, DelayMS: -1, Reason: ReasonTimeout}
	geo := CompatDest{State: ServiceBlocked, DelayMS: 90, Code: 403, Reason: ReasonRegion}
	rate := CompatDest{State: ServiceUnknown, DelayMS: 80, Code: 429, Reason: ReasonRateLimited}
	for _, c := range []struct {
		dests  []CompatDest
		state  string
		reason string
	}{
		{[]CompatDest{ok, ok}, ServiceOK, ""},
		{[]CompatDest{slow}, ServiceSlow, ReasonSlow},
		{[]CompatDest{ok, dead}, ServiceSlow, ReasonPartial},
		{[]CompatDest{dead, dead}, ServiceFail, ReasonTimeout},
		{[]CompatDest{ok, geo}, ServiceBlocked, ReasonRegion},
		{[]CompatDest{rate}, ServiceUnknown, ReasonRateLimited},
		{nil, ServiceUnknown, ReasonNotCheck},
	} {
		got := summarize("x", c.dests, 1500)
		if got.State != c.state || got.Reason != c.reason {
			t.Errorf("%v: %s/%s, want %s/%s", c.dests, got.State, got.Reason, c.state, c.reason)
		}
	}
	if r := reasonOf("context deadline exceeded"); r != ReasonTimeout {
		t.Errorf("deadline: %s", r)
	}
	if r := reasonOf("remote error: tls: handshake failure"); r != ReasonTLS {
		t.Errorf("tls: %s", r)
	}
	if r := reasonOf("dial tcp: lookup x: no such host"); r != ReasonDNS {
		t.Errorf("dns: %s", r)
	}
}

func TestEncryption(t *testing.T) {
	for _, c := range []struct {
		l    *Link
		want string
	}{
		{&Link{Protocol: "vless", Outbound: map[string]any{"tls": map[string]any{"enabled": true, "reality": map[string]any{"enabled": true}}}}, "reality"},
		{&Link{Protocol: "trojan", Outbound: map[string]any{"tls": map[string]any{"enabled": true}}}, "tls"},
		{&Link{Protocol: "hysteria2", Outbound: map[string]any{}}, "quic"},
		{&Link{Protocol: "shadowsocks", Outbound: map[string]any{"method": "chacha20-ietf-poly1305"}}, "shadowsocks:chacha20-ietf-poly1305"},
		{&Link{Protocol: "vmess", Outbound: map[string]any{"security": "auto"}}, "vmess"},
		{&Link{Protocol: "vless", Outbound: map[string]any{}}, "none"},
		{&Link{Protocol: "wireguard", Outbound: map[string]any{"type": "wireguard"}}, "wireguard"},
	} {
		if got := Encryption(c.l); got != c.want {
			t.Errorf("%s: %s, want %s", c.l.Protocol, got, c.want)
		}
	}
}

func TestCompatTestThroughConfig(t *testing.T) {
	ok := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, _ *http.Request) {
		_, _ = w.Write([]byte("hello"))
	}))
	defer ok.Close()
	geo := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, _ *http.Request) {
		w.WriteHeader(http.StatusForbidden)
	}))
	defer geo.Close()
	port, pw := ssServer(t)
	link := ssLink(t, port, pw, "good")
	services := []CompatService{
		{ID: "a", URLs: []string{ok.URL, ok.URL + "/two"}},
		{ID: "b", URLs: []string{geo.URL}},
		{ID: "c", Check: "none"},
	}
	res := CompatTest(context.Background(), link, services, ok.URL, "127.0.0.1", CompatOptions{TimeoutMS: 2000, Samples: 3})
	if !res.Route.OK || res.Route.LossPct != 0 || res.Route.Samples != 3 {
		t.Fatalf("route: %+v", res.Route)
	}
	if res.Route.Encryption == "" || res.Route.Protocol == "" {
		t.Fatalf("route without encryption/protocol: %+v", res.Route)
	}
	want := map[string]string{"a": ServiceOK, "b": ServiceBlocked, "c": ServiceUnknown}
	for _, s := range res.Services {
		if s.State != want[s.ID] {
			t.Errorf("%s: %s, want %s (%+v)", s.ID, s.State, want[s.ID], s)
		}
	}
	if len(res.Services[0].Dests) != 2 {
		t.Errorf("a: %d destinations, want 2", len(res.Services[0].Dests))
	}
	// Light: only the main destination.
	light := CompatTest(context.Background(), link, services[:1], ok.URL, "127.0.0.1", CompatOptions{Light: true, TimeoutMS: 2000})
	if len(light.Services[0].Dests) != 1 || light.Route.Samples != 2 {
		t.Errorf("light: %+v", light)
	}
}
