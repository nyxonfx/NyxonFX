package publicbox

import "testing"

func TestStealthOutbound(t *testing.T) {
	tlsLink, err := ParseLink("trojan://pw@example.com:443?security=tls&sni=example.com#t")
	if err != nil {
		t.Fatal(err)
	}
	s := stealthLink(tlsLink)
	tls := s.Outbound["tls"].(map[string]any)
	if tls["fragment"] != true || tls["record_fragment"] != true {
		t.Fatalf("not fragmented: %v", tls)
	}
	if _, changed := tlsLink.Outbound["tls"].(map[string]any)["fragment"]; changed {
		t.Fatal("original link changed")
	}
	if s.URI != tlsLink.URI || s.Name != tlsLink.Name {
		t.Fatal("identity changed")
	}
	// The options still start sing-box.
	inst, err := startInstance(s.Outbound, nil, "127.0.0.1")
	if err != nil {
		t.Fatal(err)
	}
	inst.close()

	// Plain Shadowsocks has no TLS; QUIC is left alone.
	ss := stealthLink(ssLink(t, 1000, "p", "s"))
	if _, has := ss.Outbound["tls"]; has {
		t.Fatal("tls added to shadowsocks")
	}
	hy, err := ParseLink("hysteria2://pw@example.com:443?sni=example.com#h")
	if err == nil {
		if h := stealthLink(hy).Outbound["tls"].(map[string]any); h["fragment"] == true {
			t.Fatal("quic fragmented")
		}
	}
	// A chain's entry is fragmented too.
	c, err := ParseLink(ChainLink(tlsLink.URI, ssURI(1000, "p", "x"), ""))
	if err != nil {
		t.Fatal(err)
	}
	entry := stealthLink(c).Outbound[chainEntryKey].(map[string]any)
	if entry["tls"].(map[string]any)["fragment"] != true {
		t.Fatal("chain entry not fragmented")
	}
}
