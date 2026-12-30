package publicbox

// NyxonFX Stealth mode (Settings › Advanced features › Stealth mode, off
// by default): the running config's TLS handshake is split so a filter
// that reads the server name (SNI) in one piece does not see it, with
// sing-box's own TLS options: fragment (the ClientHello across TCP
// segments) and record_fragment (across TLS records). Only TCP configs
// with plain TLS are changed: Reality, QUIC (Hysteria2, TUIC) and
// WireGuard are left as they are. A Multi-Hop chain's entry is changed
// the same way (chain.go).

var quicTypes = map[string]bool{"hysteria2": true, "tuic": true}

// stealthOutbound is a copy of ob with fragmentation on its TLS, or ob
// itself when there is nothing to change.
func stealthOutbound(ob map[string]any) map[string]any {
	if ob == nil {
		return nil
	}
	out := make(map[string]any, len(ob))
	for k, v := range ob {
		out[k] = v
	}
	if entry, ok := out[chainEntryKey].(map[string]any); ok {
		out[chainEntryKey] = stealthOutbound(entry)
	}
	t, _ := out["type"].(string)
	if quicTypes[t] || isEndpoint(out) {
		return out
	}
	tls, ok := out["tls"].(map[string]any)
	if !ok || tls["enabled"] != true {
		return out
	}
	if _, reality := tls["reality"]; reality {
		return out
	}
	nt := make(map[string]any, len(tls)+2)
	for k, v := range tls {
		nt[k] = v
	}
	nt["fragment"] = true
	nt["record_fragment"] = true
	out["tls"] = nt
	return out
}

// stealthLink is link with stealthOutbound applied (a copy; the pool and
// the saved link are never changed).
func stealthLink(link *Link) *Link {
	if link == nil {
		return nil
	}
	c := *link
	c.Outbound = stealthOutbound(link.Outbound)
	return &c
}
