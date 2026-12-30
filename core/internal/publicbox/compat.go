package publicbox

// NyxonFX: the compatibility test, built on the per-config service test
// (services.go). One config runs on its own, as in ServiceTest, and:
//
//  1. the route itself is checked: a few light requests to the test URL
//     give its delay and how many were lost;
//  2. each service is fetched at several of its own destinations (light
//     requests, a small part of each page read), and, in a full test, each
//     destination's name is also looked up with the app's DNS to see
//     whether the local network poisons it (Iran's block page);
//  3. delays and errors are recorded with a reason the app can say in
//     words;
//  4. the app tries an alternate route for what failed (it calls this
//     again with another config);
//  5. results carry no personal data: no account, no traffic content.
//
// A service that cannot be checked directly is "unknown", never ok or fail.

import (
	"context"
	"errors"
	"net/http"
	"net/url"
	"sort"
	"strings"
	"sync"
	"time"

	N "github.com/sagernet/sing/common/network"
)

// CompatService is one service of the compatibility test: its own
// destinations (the first is the main one) and how it can be checked.
type CompatService struct {
	ID   string   `json:"id"`
	URLs []string `json:"urls"`
	// Check is "" (fetch the destinations) or "none" (it cannot be checked
	// over HTTP: answered unknown).
	Check string `json:"check,omitempty"`
}

// CompatOptions shape one run.
type CompatOptions struct {
	// Light reads less of each page, fetches only each service's main
	// destination and samples the route fewer times (low-data mode).
	Light bool `json:"light,omitempty"`
	// Samples is how many light requests time the route (default 4; 2 when
	// Light).
	Samples int `json:"samples,omitempty"`
	// SlowMS: a service slower than this is "slow" (default 1500).
	SlowMS int `json:"slow_ms,omitempty"`
	// TimeoutMS bounds each request (default 8000).
	TimeoutMS int `json:"timeout_ms,omitempty"`
	// DNS also looks each destination up with the app's DNS (full runs).
	DNS bool `json:"dns,omitempty"`
}

// Compat states: ServiceOK, ServiceBlocked and ServiceFail, and these.
const (
	ServiceSlow    = "slow"
	ServiceUnknown = "unknown"
)

// Reasons the app says in words.
const (
	ReasonNone        = ""
	ReasonSlow        = "slow"          // answered, but slowly
	ReasonPartial     = "partial"       // some destinations answered, some did not
	ReasonTimeout     = "timeout"       // no answer in time
	ReasonDNS         = "dns"           // the name could not be resolved through the route
	ReasonTLS         = "tls"           // the secure connection failed
	ReasonRefused     = "refused"       // the connection was refused or reset
	ReasonServer      = "server_error"  // the service answered with an error (5xx)
	ReasonRegion      = "region"        // the service refuses this exit country
	ReasonRateLimited = "rate_limited"  // the service asked to slow down (429)
	ReasonNotCheck    = "not_checkable" // cannot be checked over HTTP
	ReasonDestFailed  = "dest_failed"   // the destination test could not run
	ReasonRoute       = "route_failed"  // the config did not start or carries nothing
)

// CompatDest is one destination of a service.
type CompatDest struct {
	Host    string `json:"host"`
	State   string `json:"state"`
	DelayMS int    `json:"delay_ms"`
	Code    int    `json:"code,omitempty"`
	Reason  string `json:"reason,omitempty"`
	// LocalDNS: "ok", "poisoned" (the app's DNS answers the block page) or
	// "fail"; empty when not looked up.
	LocalDNS string `json:"local_dns,omitempty"`
}

// CompatServiceResult is one service through one config.
type CompatServiceResult struct {
	ID      string       `json:"id"`
	State   string       `json:"state"`
	DelayMS int          `json:"delay_ms"`
	Reason  string       `json:"reason,omitempty"`
	Dests   []CompatDest `json:"dests,omitempty"`
}

// CompatRoute is the route (the config) itself.
type CompatRoute struct {
	OK         bool   `json:"ok"`
	DelayMS    int    `json:"delay_ms"`   // median of the samples that answered; -1 none
	LossPct    int    `json:"loss_pct"`   // samples lost, 0–100
	Samples    int    `json:"samples"`    // samples sent
	Encryption string `json:"encryption"` // see Encryption
	Protocol   string `json:"protocol"`   // vless, vmess, trojan, ...
	Error      string `json:"error,omitempty"`
}

// CompatResult is one run through one config.
type CompatResult struct {
	Route    CompatRoute           `json:"route"`
	Services []CompatServiceResult `json:"services"`
	TestedAt time.Time             `json:"tested_at"`
}

// Encryption names how link's traffic is protected on the wire: "reality",
// "tls", "quic" (TLS 1.3 inside QUIC), "wireguard", "shadowsocks:<method>",
// "vmess" (VMess's own encryption, no TLS) or "none".
func Encryption(link *Link) string {
	if link == nil {
		return "none"
	}
	o := link.Outbound
	if t, ok := o["type"].(string); ok && t == "wireguard" || link.Protocol == "wireguard" {
		return "wireguard"
	}
	if link.UDP() {
		return "quic"
	}
	if tls, ok := o["tls"].(map[string]any); ok {
		if on, _ := tls["enabled"].(bool); on {
			if r, ok := tls["reality"].(map[string]any); ok {
				if on, _ := r["enabled"].(bool); on {
					return "reality"
				}
			}
			return "tls"
		}
	}
	switch link.Protocol {
	case "shadowsocks", "ss":
		m, _ := o["method"].(string)
		if m == "" || m == "none" || m == "plain" {
			return "none"
		}
		return "shadowsocks:" + m
	case "vmess":
		if s, _ := o["security"].(string); s == "none" || s == "zero" {
			return "none"
		}
		return "vmess"
	}
	return "none"
}

// reasonOf turns a request error into a reason.
func reasonOf(err string) string {
	e := strings.ToLower(err)
	switch {
	case e == "":
		return ReasonNone
	case strings.Contains(e, "timeout") || strings.Contains(e, "deadline"):
		return ReasonTimeout
	case strings.Contains(e, "no such host") || strings.Contains(e, "lookup") || strings.Contains(e, "dns"):
		return ReasonDNS
	case strings.Contains(e, "tls") || strings.Contains(e, "certificate") || strings.Contains(e, "handshake"):
		return ReasonTLS
	case strings.Contains(e, "refused") || strings.Contains(e, "reset") || strings.Contains(e, "eof") || strings.Contains(e, "broken pipe"):
		return ReasonRefused
	}
	return ReasonDestFailed
}

// destOf reads one fetched destination.
func destOf(host string, r ServiceResult) CompatDest {
	d := CompatDest{Host: host, State: r.State, DelayMS: r.DelayMS, Code: r.Code}
	switch {
	case r.Code == http.StatusTooManyRequests:
		d.State, d.Reason = ServiceUnknown, ReasonRateLimited
	case r.State == ServiceBlocked:
		d.Reason = ReasonRegion
	case r.State == ServiceFail && r.Code >= 500:
		d.Reason = ReasonServer
	case r.State == ServiceFail:
		d.Reason = reasonOf(r.Error)
	}
	return d
}

// summarize decides a service from its destinations.
func summarize(id string, dests []CompatDest, slowMS int) CompatServiceResult {
	out := CompatServiceResult{ID: id, State: ServiceFail, DelayMS: -1, Dests: dests}
	if len(dests) == 0 {
		out.State, out.Reason = ServiceUnknown, ReasonNotCheck
		return out
	}
	var ok, fail, blocked, unknown int
	best := -1
	firstFail := ""
	for _, d := range dests {
		switch d.State {
		case ServiceOK:
			ok++
			if best < 0 || d.DelayMS < best {
				best = d.DelayMS
			}
		case ServiceBlocked:
			blocked++
		case ServiceUnknown:
			unknown++
		default:
			fail++
			if firstFail == "" {
				firstFail = d.Reason
			}
		}
	}
	out.DelayMS = best
	switch {
	case blocked > 0:
		out.State, out.Reason = ServiceBlocked, ReasonRegion
	case ok > 0 && fail > 0:
		out.State, out.Reason = ServiceSlow, ReasonPartial
	case ok > 0 && best > slowMS:
		out.State, out.Reason = ServiceSlow, ReasonSlow
	case ok > 0:
		out.State = ServiceOK
	case unknown > 0:
		out.State, out.Reason = ServiceUnknown, ReasonRateLimited
	default:
		out.State = ServiceFail
		out.Reason = firstFail
		if out.Reason == "" {
			out.Reason = ReasonDestFailed
		}
	}
	return out
}

// sampleRoute times samples light requests to testURL through dialer,
// one after another: the median delay of those that answered and the share
// lost.
func sampleRoute(ctx context.Context, dialer N.Dialer, testURL string, samples int, timeout time.Duration) (int, int) {
	var got []int
	for i := 0; i < samples; i++ {
		if ctx.Err() != nil {
			break
		}
		if ms, err := urlDelay(ctx, dialer, testURL, timeout); err == nil && ms > 0 {
			got = append(got, ms)
		}
	}
	loss := 100
	if samples > 0 {
		loss = (samples - len(got)) * 100 / samples
	}
	if len(got) == 0 {
		return -1, loss
	}
	sort.Ints(got)
	return got[len(got)/2], loss
}

// localDNS looks host up with the app's DNS: ok, poisoned or fail.
func localDNS(ctx context.Context, host, dns string) string {
	_, err := resolveChecked(ctx, host, dns, 2*time.Second)
	switch {
	case err == nil:
		return "ok"
	case errors.Is(err, errBlockPage):
		return "poisoned"
	}
	return "fail"
}

func hostOf(raw string) string {
	u, err := url.Parse(raw)
	if err != nil {
		return ""
	}
	return u.Hostname()
}

// compatLightBody is how much of a page a light run reads.
const compatLightBody = 16 << 10

// CompatTest runs link on its own and checks the route and every service
// through it (all services at once, each service's destinations at once).
func CompatTest(ctx context.Context, link *Link, services []CompatService, testURL string, dnsServer string, o CompatOptions) CompatResult {
	if o.Samples <= 0 {
		o.Samples = 4
		if o.Light {
			o.Samples = 2
		}
	}
	if o.SlowMS <= 0 {
		o.SlowMS = 1500
	}
	if o.TimeoutMS <= 0 {
		o.TimeoutMS = 8000
	}
	timeout := time.Duration(o.TimeoutMS) * time.Millisecond
	res := CompatResult{
		Route:    CompatRoute{DelayMS: -1, LossPct: 100, Samples: o.Samples, Encryption: Encryption(link), Protocol: link.Protocol},
		TestedAt: time.Now().UTC(),
	}
	failAll := func(e string) CompatResult {
		res.Route.Error = e
		for _, s := range services {
			res.Services = append(res.Services, CompatServiceResult{ID: s.ID, State: ServiceUnknown, DelayMS: -1, Reason: ReasonRoute})
		}
		return res
	}
	if blockedName(ctx, link, dnsServer, timeout) {
		return failAll(errBlockPage.Error())
	}
	inst, err := startInstance(link.Outbound, nil, dnsServer)
	if err != nil {
		return failAll(err.Error())
	}
	defer inst.close()

	res.Route.DelayMS, res.Route.LossPct = sampleRoute(ctx, inst.outbound, testURL, o.Samples, timeout)
	res.Route.OK = res.Route.DelayMS > 0
	if !res.Route.OK {
		// The route carries nothing: the services cannot be judged
		// through it (unknown, not failed).
		return failAll("no answer through this config")
	}

	limit := int64(serviceBodyLimit)
	if o.Light {
		limit = compatLightBody
	}
	res.Services = make([]CompatServiceResult, len(services))
	var wg sync.WaitGroup
	for i, s := range services {
		wg.Add(1)
		go func() {
			defer wg.Done()
			urls := s.URLs
			if s.Check == "none" || len(urls) == 0 {
				res.Services[i] = summarize(s.ID, nil, o.SlowMS)
				return
			}
			if o.Light && len(urls) > 1 {
				urls = urls[:1]
			}
			dests := make([]CompatDest, len(urls))
			var dwg sync.WaitGroup
			for j, u := range urls {
				dwg.Add(1)
				go func() {
					defer dwg.Done()
					r := probeServiceLimit(ctx, inst.outbound, Service{ID: s.ID, URL: u}, timeout, limit)
					d := destOf(hostOf(u), r)
					if o.DNS && !o.Light {
						d.LocalDNS = localDNS(ctx, d.Host, dnsServer)
					}
					dests[j] = d
				}()
			}
			dwg.Wait()
			res.Services[i] = summarize(s.ID, dests, o.SlowMS)
		}()
	}
	wg.Wait()
	return res
}
