package saver

import (
	"encoding/json"
	"net/netip"
	"os"
	"path/filepath"
	"sort"
	"strings"
)

// Settings are Data Saver's settings (SettingsFile in the app's data
// folder). All off by default.
type Settings struct {
	// Enabled sends Iranian destinations directly and leaves Iranian apps
	// out of the VPN.
	Enabled bool `json:"enabled"`
	// HeavyApps also leaves the heavy background apps (Lists.HeavyApps) out
	// of the VPN.
	HeavyApps bool `json:"heavy_apps"`
	// Alert tells the user when a known Iranian site went through the
	// tunnel today (with Data Saver off). On by default.
	Alert *bool `json:"alert,omitempty"`
}

// AlertOn is Alert with its default.
func (s Settings) AlertOn() bool { return s.Alert == nil || *s.Alert }

// SettingsFile holds Settings.
const SettingsFile = "nyx-saver.json"

// LoadSettings reads the settings; missing or unreadable is all off.
func LoadSettings(dir string) Settings {
	var s Settings
	if b, err := os.ReadFile(filepath.Join(dir, SettingsFile)); err == nil {
		_ = json.Unmarshal(b, &s)
	}
	return s
}

// SaveSettings merges the JSON object raw into the settings, saves and
// answers them.
func SaveSettings(dir string, raw []byte) (Settings, error) {
	s := LoadSettings(dir)
	if err := json.Unmarshal(raw, &s); err != nil {
		return s, err
	}
	b, _ := json.Marshal(s)
	return s, writeFile(filepath.Join(dir, SettingsFile), b)
}

// DirectTag is the sing-box outbound Data Saver adds.
const DirectTag = "direct"

// Route is what the sing-box route rules are built from.
type Route struct {
	// Domains are domain suffixes that go directly.
	Domains []string
	// Prefixes are networks that go directly (geoip:ir and the like),
	// for connections to an address rather than a name.
	Prefixes []netip.Prefix
}

// maxDomains bounds the domains handed to sing-box (memory on a phone).
const maxDomains = 120_000

// RouteFor builds the Route of the lists plus the routing folder's Iran
// lists when the Firefox engine downloaded them (geoip.dat's "ir",
// iran.dat's or geosite.dat's "ir"). extraDomains and extraPrefixes come
// from those files; either may be nil.
func RouteFor(l Lists, extraDomains []string, extraPrefixes []netip.Prefix) Route {
	seen := map[string]bool{}
	var domains []string
	add := func(list []string) {
		for _, d := range list {
			d = strings.ToLower(strings.Trim(strings.TrimSpace(d), "."))
			if d == "" || seen[d] || len(domains) >= maxDomains {
				continue
			}
			seen[d] = true
			domains = append(domains, d)
		}
	}
	add(l.Domains)
	add(extraDomains)
	sort.Strings(domains)
	return Route{Domains: domains, Prefixes: cleanPrefixes(extraPrefixes)}
}

// cleanPrefixes masks, dedupes and sorts; private and loopback networks
// are left to the private rule.
func cleanPrefixes(in []netip.Prefix) []netip.Prefix {
	seen := map[netip.Prefix]bool{}
	var out []netip.Prefix
	for _, p := range in {
		if !p.IsValid() {
			continue
		}
		p = p.Masked()
		if seen[p] || p.Bits() == 0 {
			continue
		}
		seen[p] = true
		out = append(out, p)
	}
	sort.Slice(out, func(i, j int) bool {
		if c := out[i].Addr().Compare(out[j].Addr()); c != 0 {
			return c < 0
		}
		return out[i].Bits() < out[j].Bits()
	})
	return out
}

// SingBoxRules are sing-box (1.11+) route rules that send the route's
// destinations, and private networks, to the DirectTag outbound. The
// caller adds that outbound ({"type": "direct", "tag": DirectTag}) and
// keeps its own final outbound for everything else.
func (r Route) SingBoxRules() []any {
	rules := []any{
		map[string]any{"ip_is_private": true, "action": "route", "outbound": DirectTag},
	}
	if len(r.Domains) > 0 {
		rules = append(rules, map[string]any{
			"domain_suffix": append([]string(nil), r.Domains...),
			"action":        "route",
			"outbound":      DirectTag,
		})
	}
	if len(r.Prefixes) > 0 {
		cidrs := make([]string, len(r.Prefixes))
		for i, p := range r.Prefixes {
			cidrs[i] = p.String()
		}
		rules = append(rules, map[string]any{
			"ip_cidr":  cidrs,
			"action":   "route",
			"outbound": DirectTag,
		})
	}
	return rules
}

// Apply adds the direct outbound and the rules to a sing-box configuration
// (the map publicbox builds), before its own rules; the final outbound
// stays.
func (r Route) Apply(options map[string]any) {
	outbounds, _ := options["outbounds"].([]any)
	options["outbounds"] = append(outbounds, map[string]any{"type": "direct", "tag": DirectTag})
	route, _ := options["route"].(map[string]any)
	if route == nil {
		route = map[string]any{}
		options["route"] = route
	}
	existing, _ := route["rules"].([]any)
	route["rules"] = append(r.SingBoxRules(), existing...)
}
