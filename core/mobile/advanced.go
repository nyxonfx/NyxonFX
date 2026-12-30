package mobile

// NyxonFX Advanced features (app/lib/nyx/advanced/): the multi-probe
// quality test, the speed test and the Multi-Hop link, through the public
// configs' engine (internal/publicbox/speed.go, chain.go). Called on the
// channel nyx/tunnel (PublicVpnService.kt); each answers JSON.

import (
	"context"
	"encoding/json"
	"time"

	"github.com/armanlife/arman-vpn-client/core/internal/publicbox"
)

func advancedJSON(v any) string {
	b, _ := json.Marshal(v)
	return string(b)
}

// PublicProbe measures uri (the running config when uri is "") with
// samples light requests one after another: {"samples", "median_ms",
// "jitter_ms", "loss_pct", "score"}; lower score is better, -1 unusable.
func PublicProbe(uri string, samples int32) string {
	m, err := publicEngine()
	if err != nil {
		return advancedJSON(publicbox.ProbeResult{MedianMS: -1, LossPct: 100, Score: -1, Error: err.Error()})
	}
	n := int(samples)
	if n < 1 || n > 20 {
		n = 5
	}
	ctx, cancel := context.WithTimeout(context.Background(), 2*time.Minute)
	defer cancel()
	if uri == "" {
		return advancedJSON(m.ProbeRunning(ctx, n))
	}
	l, err := publicbox.ParseLink(uri)
	if err != nil {
		return advancedJSON(publicbox.ProbeResult{MedianMS: -1, LossPct: 100, Score: -1, Error: err.Error()})
	}
	s := m.Settings()
	return advancedJSON(publicbox.Probe(ctx, l, s.TestURL, n,
		time.Duration(s.TestTimeoutMS)*time.Millisecond, m.DNS()))
}

// PublicSpeedTest downloads up to maxBytes (10 MB when 0, at most 50 MB)
// through uri (the running config when uri is ""), for at most 15 s:
// {"bytes", "millis", "mbps", "latency_ms"}.
func PublicSpeedTest(uri string, maxBytes int64) string {
	m, err := publicEngine()
	if err != nil {
		return advancedJSON(publicbox.SpeedResult{Error: err.Error()})
	}
	if maxBytes <= 0 {
		maxBytes = 10 << 20
	}
	if maxBytes > 50<<20 {
		maxBytes = 50 << 20
	}
	const limit = 15 * time.Second
	ctx, cancel := context.WithTimeout(context.Background(), limit+20*time.Second)
	defer cancel()
	if uri == "" {
		return advancedJSON(m.SpeedRunning(ctx, "", maxBytes, limit))
	}
	l, err := publicbox.ParseLink(uri)
	if err != nil {
		return advancedJSON(publicbox.SpeedResult{Error: err.Error()})
	}
	return advancedJSON(publicbox.SpeedTest(ctx, l, "", maxBytes, limit, m.DNS()))
}

// PublicChainLink writes the Multi-Hop link of entry → exit; "" when
// either is not a link the engine reads.
func PublicChainLink(entry, exit, name string) string {
	s := publicbox.ChainLink(entry, exit, name)
	if _, err := publicbox.ParseLink(s); err != nil {
		return ""
	}
	return s
}
