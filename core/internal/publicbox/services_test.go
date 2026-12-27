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
