package publicbox

// NyxonFX: the per-config service test. One config runs on its own (as in
// Test) and the well-known services people need are fetched through it at
// the same time: each one answers ok (reachable, with its delay), blocked
// (it answered, but refuses this server's country: HTTP 403/451 or a
// "not available in your region" page), or fail (no answer in time).

import (
	"context"
	"errors"
	"io"
	"net/http"
	"strings"
	"sync"
	"time"

	N "github.com/sagernet/sing/common/network"
)

// Service is one site the service test fetches.
type Service struct {
	ID  string `json:"id"`
	URL string `json:"url"`
}

// DefaultServices are the sites the app's Test sheet shows.
var DefaultServices = []Service{
	{"gemini", "https://gemini.google.com/"},
	{"chatgpt", "https://chatgpt.com/"},
	{"claude", "https://claude.ai/"},
	{"youtube", "https://www.youtube.com/"},
	{"instagram", "https://www.instagram.com/"},
	{"telegram", "https://web.telegram.org/"},
	{"google", "https://www.google.com/"},
}

// Service states.
const (
	ServiceOK      = "ok"
	ServiceBlocked = "blocked"
	ServiceFail    = "fail"
)

// ServiceResult is one service through one config.
type ServiceResult struct {
	ID      string `json:"id"`
	State   string `json:"state"`
	DelayMS int    `json:"delay_ms"` // to the answer's headers; -1 on fail
	Code    int    `json:"code,omitempty"`
	Error   string `json:"error,omitempty"`
}

// regionMarks are the words of the "not in your country" pages (ChatGPT's
// unsupported_country, Claude's app-unavailable-in-region, Google's and
// others' plain sentences), lowercased, with a straight apostrophe.
var regionMarks = []string{
	"unsupported_country",
	"unsupported-country",
	"app-unavailable-in-region",
	"unavailable-in-region",
	"not available in your country",
	"not available in your region",
	"isn't available in your country",
	"isn't available in your region",
	"isn't supported in your country",
	"not supported in your country",
	"not supported in your region",
	"currently unavailable in your region",
	"is not available in your location",
}

// classifyService reads one answer: code, the final address after
// redirects, the answer's headers and the start of its body.
func classifyService(code int, finalURL string, header http.Header, body string) string {
	low := strings.ToLower(strings.ReplaceAll(body, "\u2019", "'"))
	where := strings.ToLower(finalURL)
	for _, m := range regionMarks {
		if strings.Contains(where, m) || strings.Contains(low, m) {
			return ServiceBlocked
		}
	}
	// Cloudflare's bot check answers 403 to a client that is not a
	// browser: the service itself is reachable from this server.
	if code == http.StatusForbidden && (header.Get("Cf-Mitigated") == "challenge" ||
		strings.Contains(low, "challenge-platform") || strings.Contains(low, "just a moment")) {
		return ServiceOK
	}
	if code == http.StatusForbidden || code == http.StatusUnavailableForLegalReasons {
		return ServiceBlocked
	}
	if code >= 500 {
		return ServiceFail
	}
	return ServiceOK
}

// serviceBodyLimit is how much of a page is read for the region marks.
const serviceBodyLimit = 256 << 10

// probeServices fetches every service through dialer at the same time,
// each within timeout.
func probeServices(ctx context.Context, dialer N.Dialer, services []Service, timeout time.Duration) []ServiceResult {
	out := make([]ServiceResult, len(services))
	var wg sync.WaitGroup
	for i, s := range services {
		wg.Add(1)
		go func() {
			defer wg.Done()
			out[i] = probeService(ctx, dialer, s, timeout)
		}()
	}
	wg.Wait()
	return out
}

func probeService(ctx context.Context, dialer N.Dialer, s Service, timeout time.Duration) ServiceResult {
	return probeServiceLimit(ctx, dialer, s, timeout, serviceBodyLimit)
}

// probeServiceLimit fetches s through dialer, reading at most limit bytes
// of its page (the compatibility test's light runs read less).
func probeServiceLimit(ctx context.Context, dialer N.Dialer, s Service, timeout time.Duration, limit int64) (r ServiceResult) {
	r = ServiceResult{ID: s.ID, State: ServiceFail, DelayMS: -1}
	defer func() {
		if p := recover(); p != nil {
			r = ServiceResult{ID: s.ID, State: ServiceFail, DelayMS: -1, Error: "sing-box"}
		}
	}()
	ctx, cancel := context.WithTimeout(ctx, timeout)
	defer cancel()
	req, err := http.NewRequestWithContext(ctx, http.MethodGet, s.URL, nil)
	if err != nil {
		r.Error = err.Error()
		return r
	}
	req.Header.Set("User-Agent", "Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0 Mobile Safari/537.36")
	req.Header.Set("Accept", "text/html,application/xhtml+xml,*/*;q=0.8")
	req.Header.Set("Accept-Language", "en-US,en;q=0.9")
	start := time.Now()
	resp, err := httpThrough(dialer, timeout).Do(req)
	if err != nil {
		r.Error = shortError(err)
		return r
	}
	defer resp.Body.Close()
	r.DelayMS = int(time.Since(start).Milliseconds())
	if r.DelayMS < 1 {
		r.DelayMS = 1
	}
	r.Code = resp.StatusCode
	b, _ := io.ReadAll(io.LimitReader(resp.Body, limit))
	final := s.URL
	if resp.Request != nil && resp.Request.URL != nil {
		final = resp.Request.URL.String()
	}
	r.State = classifyService(resp.StatusCode, final, resp.Header, string(b))
	if r.State == ServiceFail {
		r.Error = resp.Status
	}
	return r
}

func shortError(err error) string {
	if errors.Is(err, context.DeadlineExceeded) || strings.Contains(err.Error(), "Client.Timeout") {
		return "timeout"
	}
	s := err.Error()
	if len(s) > 80 {
		s = s[:80]
	}
	return s
}

// ServiceTest runs link on its own and fetches services through it, all
// at once, each within timeout. A config that does not start fails them
// all with its error.
func ServiceTest(ctx context.Context, link *Link, services []Service, timeout time.Duration, dnsServer string) []ServiceResult {
	if len(services) == 0 {
		services = DefaultServices
	}
	failAll := func(e string) []ServiceResult {
		out := make([]ServiceResult, len(services))
		for i, s := range services {
			out[i] = ServiceResult{ID: s.ID, State: ServiceFail, DelayMS: -1, Error: e}
		}
		return out
	}
	if blockedName(ctx, link, dnsServer, timeout) {
		return failAll(errBlockPage.Error())
	}
	inst, err := startInstance(link.Outbound, nil, dnsServer)
	if err != nil {
		return failAll(err.Error())
	}
	defer inst.close()
	return probeServices(ctx, inst.outbound, services, timeout)
}
