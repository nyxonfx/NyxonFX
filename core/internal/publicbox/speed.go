package publicbox

// NyxonFX Advanced: the speed test and the multi-probe quality score
// (Settings › Advanced features › Speed test & smart select). Both run
// through a config with sing-box: the running one, or one on its own.

import (
	"context"
	"errors"
	"io"
	"math"
	"net/http"
	"sort"
	"strconv"
	"time"

	N "github.com/sagernet/sing/common/network"
)

// SpeedTestURL answers with as many bytes as asked (Cloudflare's speed
// test); %d is the byte count.
const SpeedTestURL = "https://speed.cloudflare.com/__down?bytes="

// ProbeResult is a config's quality over several light requests.
type ProbeResult struct {
	Samples  []int  `json:"samples"`   // ms each, -1 lost
	MedianMS int    `json:"median_ms"` // -1 when none answered
	JitterMS int    `json:"jitter_ms"` // mean change between answers
	LossPct  int    `json:"loss_pct"`  // 0–100
	Score    int    `json:"score"`     // lower is better; -1 unusable
	Error    string `json:"error,omitempty"`
}

// QualityScore folds latency, jitter and loss into one number, lower is
// better: median + 2 × jitter + 15 ms per lost percent. A route that lost
// every sample scores -1.
func QualityScore(median, jitter, loss int) int {
	if median <= 0 || loss >= 100 {
		return -1
	}
	return median + 2*jitter + 15*loss
}

func summarizeProbe(samples []int) ProbeResult {
	var got []int
	for _, s := range samples {
		if s > 0 {
			got = append(got, s)
		}
	}
	r := ProbeResult{Samples: samples, MedianMS: -1, LossPct: 100, Score: -1}
	if len(samples) > 0 {
		r.LossPct = (len(samples) - len(got)) * 100 / len(samples)
	}
	if len(got) == 0 {
		return r
	}
	// Jitter in answer order (RFC 3550's idea, without smoothing).
	var diff float64
	for i := 1; i < len(got); i++ {
		diff += math.Abs(float64(got[i] - got[i-1]))
	}
	if len(got) > 1 {
		r.JitterMS = int(math.Round(diff / float64(len(got)-1)))
	}
	sorted := append([]int(nil), got...)
	sort.Ints(sorted)
	r.MedianMS = sorted[len(sorted)/2]
	r.Score = QualityScore(r.MedianMS, r.JitterMS, r.LossPct)
	return r
}

// probeDialer times samples requests through dialer, one after another.
// The first request opens the route (handshakes) and is not counted
// unless it is the only one that answers.
func probeDialer(ctx context.Context, dialer N.Dialer, testURL string, samples int, timeout time.Duration) ProbeResult {
	if samples < 1 {
		samples = 1
	}
	warm, _ := urlDelay(ctx, dialer, testURL, timeout)
	out := make([]int, 0, samples)
	for i := 0; i < samples && ctx.Err() == nil; i++ {
		ms, err := urlDelay(ctx, dialer, testURL, timeout)
		if err != nil || ms <= 0 {
			ms = -1
		}
		out = append(out, ms)
	}
	r := summarizeProbe(out)
	if r.MedianMS < 0 && warm > 0 {
		r = summarizeProbe([]int{warm})
		r.LossPct = 100 * samples / (samples + 1)
		r.Score = QualityScore(r.MedianMS, 0, r.LossPct)
	}
	return r
}

// Probe measures link on its own (a short-lived sing-box).
func Probe(ctx context.Context, link *Link, testURL string, samples int, timeout time.Duration, dnsServer string) ProbeResult {
	inst, err := startInstance(link.Outbound, nil, dnsServer)
	if err != nil {
		return ProbeResult{MedianMS: -1, LossPct: 100, Score: -1, Error: err.Error()}
	}
	defer inst.close()
	return probeDialer(ctx, inst.outbound, testURL, samples, timeout)
}

// SpeedResult is one download through a config.
type SpeedResult struct {
	Bytes     int64   `json:"bytes"`
	Millis    int64   `json:"millis"`
	Mbps      float64 `json:"mbps"`
	LatencyMS int     `json:"latency_ms"`
	Error     string  `json:"error,omitempty"`
}

// speedDialer downloads up to maxBytes from url (SpeedTestURL when empty)
// through dialer for at most maxTime, and times it.
func speedDialer(ctx context.Context, dialer N.Dialer, url string, maxBytes int64, maxTime time.Duration) SpeedResult {
	if maxBytes <= 0 {
		maxBytes = 10 << 20
	}
	if url == "" {
		url = SpeedTestURL + strconv.FormatInt(maxBytes, 10)
	}
	var r SpeedResult
	r.LatencyMS, _ = urlDelay(ctx, dialer, DefaultTestURL, 8*time.Second)
	ctx, cancel := context.WithTimeout(ctx, maxTime)
	defer cancel()
	req, err := http.NewRequestWithContext(ctx, http.MethodGet, url, nil)
	if err != nil {
		r.Error = err.Error()
		return r
	}
	resp, err := httpThrough(dialer, maxTime).Do(req)
	if err != nil {
		r.Error = err.Error()
		return r
	}
	defer resp.Body.Close()
	if resp.StatusCode/100 != 2 {
		r.Error = "HTTP " + strconv.Itoa(resp.StatusCode)
		return r
	}
	// Time from the first byte: the handshakes are the latency's part.
	first := time.Now()
	n, err := io.Copy(io.Discard, io.LimitReader(resp.Body, maxBytes))
	r.Bytes = n
	elapsed := time.Since(first)
	if n == 0 && err != nil {
		r.Error = err.Error()
		return r
	}
	r.Millis = elapsed.Milliseconds()
	if elapsed > 0 {
		r.Mbps = math.Round(float64(n)*8/elapsed.Seconds()/1e6*100) / 100
	}
	return r
}

// SpeedTest downloads through link on its own.
func SpeedTest(ctx context.Context, link *Link, url string, maxBytes int64, maxTime time.Duration, dnsServer string) SpeedResult {
	inst, err := startInstance(link.Outbound, nil, dnsServer)
	if err != nil {
		return SpeedResult{Error: err.Error()}
	}
	defer inst.close()
	return speedDialer(ctx, inst.outbound, url, maxBytes, maxTime)
}

var errNotRunning = errors.New("not running")

// ProbeRunning measures the running config.
func (m *Manager) ProbeRunning(ctx context.Context, samples int) ProbeResult {
	m.mu.Lock()
	r, s := m.runner, m.settings
	m.mu.Unlock()
	var d N.Dialer
	if r != nil {
		d = r.dialer()
	}
	if d == nil {
		return ProbeResult{MedianMS: -1, LossPct: 100, Score: -1, Error: errNotRunning.Error()}
	}
	return probeDialer(ctx, d, s.TestURL, samples, s.timeout())
}

// SpeedRunning downloads through the running config.
func (m *Manager) SpeedRunning(ctx context.Context, url string, maxBytes int64, maxTime time.Duration) SpeedResult {
	m.mu.Lock()
	r := m.runner
	m.mu.Unlock()
	var d N.Dialer
	if r != nil {
		d = r.dialer()
	}
	if d == nil {
		return SpeedResult{Error: errNotRunning.Error()}
	}
	return speedDialer(ctx, d, url, maxBytes, maxTime)
}
