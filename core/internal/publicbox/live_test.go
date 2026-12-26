//go:build publicbox_live

package publicbox

import (
	"context"
	"encoding/json"
	"testing"
	"time"
)

// TestLiveRefresh fetches the real sources and tests a few configs:
// go test -tags "publicbox_live with_quic with_utls" -run Live -v ./internal/publicbox/
func TestLiveRefresh(t *testing.T) {
	s := DefaultSettings()
	s.MaxTest = 40
	s.Concurrency = 20
	f := &fetcher{direct: newDirectClient(nil)}
	ctx, cancel := context.WithTimeout(context.Background(), 100*time.Second)
	defer cancel()
	p, rep := refreshPool(ctx, s, DefaultSources, PoolData{}, f, "1.1.1.1", func(p PoolData) { t.Logf("partial: %d", p.Count()) })
	b, _ := json.MarshalIndent(rep, "", " ")
	t.Logf("report: %s", b)
	for _, c := range sortedKeys(p.Countries) {
		for _, e := range p.Countries[c] {
			t.Logf("%s %4dms %-11s %.40s", c, e.DelayMS, e.Protocol, e.Name)
		}
	}
}
