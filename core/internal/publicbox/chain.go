package publicbox

// NyxonFX Multi-Hop: two of the user's own configs chained, entry → exit.
// sing-box dials the exit server through the entry outbound (the exit's
// "detour"), so the entry server sees only that the phone talks to the
// exit server, and the exit server sees only the entry server's address.
//
// A chain is one share link the app writes and the core reads:
//
//	nyxchain://?entry=<base64url(link)>&exit=<base64url(link)>#name
//
// Both links are ordinary share links (vless, vmess, trojan, ss,
// hysteria2, tuic, wg); a chain inside a chain is refused.

import (
	"encoding/base64"
	"errors"
	"net/url"
	"strings"
)

// ChainScheme is the scheme of a Multi-Hop link.
const ChainScheme = "nyxchain"

// chainEntryKey carries the entry outbound inside the exit's outbound map
// until buildOptions splits them; sing-box never sees it.
const chainEntryKey = "_nyx_chain_entry"

// chainEntryTag is the entry outbound's tag in sing-box's options.
const chainEntryTag = "entry"

var errChain = errors.New("bad multi-hop link")

// ChainLink writes the Multi-Hop link of entry → exit.
func ChainLink(entry, exit, name string) string {
	enc := base64.RawURLEncoding
	q := url.Values{}
	q.Set("entry", enc.EncodeToString([]byte(strings.TrimSpace(entry))))
	q.Set("exit", enc.EncodeToString([]byte(strings.TrimSpace(exit))))
	s := ChainScheme + "://?" + q.Encode()
	if name != "" {
		s += "#" + url.PathEscape(name)
	}
	return s
}

func decodeChainPart(v string) (string, error) {
	v = strings.TrimRight(strings.TrimSpace(v), "=")
	b, err := base64.RawURLEncoding.DecodeString(v)
	if err != nil {
		if b, err = base64.RawStdEncoding.DecodeString(v); err != nil {
			return "", errChain
		}
	}
	return string(b), nil
}

// parseChainLink reads a Multi-Hop link: the exit's outbound, with the
// entry's carried along for buildOptions.
func parseChainLink(s string) (*Link, error) {
	rest := s[len(ChainScheme)+len("://"):]
	name := ""
	if i := strings.Index(rest, "#"); i >= 0 {
		name = fragmentName(rest[i:])
		rest = rest[:i]
	}
	rest = strings.TrimPrefix(strings.TrimPrefix(rest, "/"), "?")
	q, err := url.ParseQuery(rest)
	if err != nil {
		return nil, errChain
	}
	entryRaw, err := decodeChainPart(q.Get("entry"))
	if err != nil {
		return nil, err
	}
	exitRaw, err := decodeChainPart(q.Get("exit"))
	if err != nil {
		return nil, err
	}
	for _, raw := range []string{entryRaw, exitRaw} {
		if strings.HasPrefix(strings.ToLower(strings.TrimSpace(raw)), ChainScheme+"://") {
			return nil, errChain
		}
	}
	entry, err := ParseLink(entryRaw)
	if err != nil {
		return nil, errors.Join(errChain, err)
	}
	exit, err := ParseLink(exitRaw)
	if err != nil {
		return nil, errors.Join(errChain, err)
	}
	ob := make(map[string]any, len(exit.Outbound)+1)
	for k, v := range exit.Outbound {
		ob[k] = v
	}
	ob[chainEntryKey] = entry.Outbound
	if name == "" {
		name = entry.Name + " → " + exit.Name
	}
	return &Link{
		URI:      s,
		Protocol: "chain",
		Name:     name,
		Host:     exit.Host,
		Port:     exit.Port,
		Outbound: ob,
	}, nil
}

// IsChain reports whether l is a Multi-Hop link.
func (l *Link) IsChain() bool { return l != nil && l.Protocol == "chain" }

// splitChain takes the entry outbound out of ob (a copy, changed in place):
// the entry, tagged, or nil when ob is a single config. The exit dials
// through the entry.
func splitChain(ob map[string]any) map[string]any {
	raw, ok := ob[chainEntryKey]
	if !ok {
		return nil
	}
	delete(ob, chainEntryKey)
	src, ok := raw.(map[string]any)
	if !ok {
		return nil
	}
	entry := make(map[string]any, len(src)+1)
	for k, v := range src {
		entry[k] = v
	}
	entry["tag"] = chainEntryTag
	ob["detour"] = chainEntryTag
	return entry
}
