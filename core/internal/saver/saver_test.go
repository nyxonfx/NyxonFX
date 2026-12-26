package saver

import (
	"github.com/armanlife/arman-vpn-client/core/internal/config"
	"net/netip"
	"testing"
	"time"
)

func TestDefaultListsAndRoute(t *testing.T) {
	l := Default()
	if !l.MatchDomain("www.digikala.com") || !l.MatchDomain("x.ir") || l.MatchDomain("google.com") {
		t.Fatal("MatchDomain")
	}
	r := RouteFor(l, []string{"Example.IR."}, []netip.Prefix{netip.MustParsePrefix("2.144.0.1/16")})
	o := map[string]any{"outbounds": []any{map[string]any{"tag": "proxy"}}, "route": map[string]any{"final": "proxy"}}
	r.Apply(o)
	if n := len(o["outbounds"].([]any)); n != 2 {
		t.Fatalf("outbounds %d", n)
	}
	if n := len(o["route"].(map[string]any)["rules"].([]any)); n != 3 {
		t.Fatalf("rules %d", n)
	}
	if o["route"].(map[string]any)["final"] != "proxy" {
		t.Fatal("final changed")
	}
}

func TestMeterAndEstimate(t *testing.T) {
	dir := t.TempDir()
	m := NewMeter(dir)
	m.DirectDown.Add(1000)
	m.TunnelUp.Add(10)
	m.Leak("digikala.com")
	s := m.Summary(time.Now(), 0.37)
	if s.Today.Direct.Down != 1000 || s.Today.Tunnel.Up != 10 || s.Today.SavedBytes != 630 || len(s.Leaks) != 1 {
		t.Fatalf("%+v", s)
	}
	if err := m.Save(dir); err != nil {
		t.Fatal(err)
	}
	if NewMeter(dir).Summary(time.Now(), 0.37).Month.Direct.Down != 1000 {
		t.Fatal("not saved")
	}
	if SavedEstimate(100, 1) != 0 {
		t.Fatal("rate 1")
	}
}

func TestFrontHopRestore(t *testing.T) {
	s := LoadFrontHop(t.TempDir())
	if s.Mode != FrontHopRelay {
		t.Fatal(s.Mode)
	}
	s.Hop = HopSpec{Port: 1080, User: "u", Password: "p"}
	n := ApplyFrontHop(&s, zeroNetwork(), FrontHopPublic, "127.0.0.1:1080")
	if !n.UpstreamProxyEnabled || n.UpstreamProxy != "127.0.0.1:1080" || s.Snapshot == nil {
		t.Fatal("public")
	}
	n = ApplyFrontHop(&s, n, FrontHopRelay, "")
	if n.UpstreamProxyEnabled || s.Snapshot != nil || s.Active != FrontHopRelay {
		t.Fatal("relay restore")
	}
}

func zeroNetwork() (n networkT) { return }

type networkT = config.Network
