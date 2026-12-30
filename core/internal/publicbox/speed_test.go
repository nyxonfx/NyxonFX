package publicbox

import (
	"context"
	"net/http"
	"net/http/httptest"
	"strings"
	"testing"
	"time"
)

func TestSummarizeProbe(t *testing.T) {
	r := summarizeProbe([]int{100, 120, -1, 110, 100})
	if r.MedianMS != 110 || r.LossPct != 20 || r.JitterMS != 13 {
		t.Fatalf("%+v", r)
	}
	if r.Score != QualityScore(110, 13, 20) || r.Score != 110+26+300 {
		t.Fatalf("score %d", r.Score)
	}
	if d := summarizeProbe([]int{-1, -1}); d.Score != -1 || d.LossPct != 100 {
		t.Fatalf("dead %+v", d)
	}
	// Steady beats jumpy at the same median.
	steady := summarizeProbe([]int{100, 101, 100, 99, 100})
	jumpy := summarizeProbe([]int{40, 160, 100, 30, 170})
	if steady.Score >= jumpy.Score {
		t.Fatalf("steady %d jumpy %d", steady.Score, jumpy.Score)
	}
}

func TestProbeAndSpeedThroughConfig(t *testing.T) {
	body := strings.Repeat("x", 512<<10)
	web := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		if r.URL.Path == "/down" {
			_, _ = w.Write([]byte(body))
			return
		}
		w.WriteHeader(http.StatusNoContent)
	}))
	defer web.Close()
	port, pw := ssServer(t)
	l := ssLink(t, port, pw, "p")
	p := Probe(context.Background(), l, web.URL, 4, 3*time.Second, "127.0.0.1")
	if p.MedianMS <= 0 || p.LossPct != 0 || len(p.Samples) != 4 || p.Score <= 0 {
		t.Fatalf("probe %+v", p)
	}
	s := SpeedTest(context.Background(), l, web.URL+"/down", 1<<20, 5*time.Second, "127.0.0.1")
	if s.Bytes != int64(len(body)) || s.Mbps <= 0 {
		t.Fatalf("speed %+v", s)
	}
	dead, _ := freePort()
	d := Probe(context.Background(), ssLink(t, dead, pw, "d"), web.URL, 2, time.Second, "127.0.0.1")
	if d.Score != -1 {
		t.Fatalf("dead %+v", d)
	}
}
