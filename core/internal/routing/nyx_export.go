package routing

// NyxonFX: the geo lists' entries for Data Saver (internal/saver), which
// hands them to sing-box as route rules for the public configs engine.

import (
	"net/netip"
	"os"
	"path/filepath"
	"sort"
	"strings"
)

// NyxGeoIP answers the networks of tag in the routing folder's geoip.dat,
// or nil when the file is not there or does not read.
func NyxGeoIP(dir, tag string) []netip.Prefix {
	data, err := os.ReadFile(filepath.Join(dir, GeoIPFile))
	if err != nil {
		return nil
	}
	tag = strings.ToLower(tag)
	var out []netip.Prefix
	err = entries(data, func(t string) bool { return t == tag }, func(_ string, body []byte) error {
		e := wire{body}
		for len(e.b) > 0 {
			field, typ, cidr, n, err := e.next()
			if err != nil {
				return err
			}
			switch {
			case field == 2 && typ == 2:
				p, err := readCIDR(cidr)
				if err != nil {
					return err
				}
				out = append(out, p)
			case field == 3 && typ == 0 && n != 0:
				// A reverse list cannot be a list of networks.
				out = nil
				return nil
			}
		}
		return nil
	})
	if err != nil {
		return nil
	}
	return out
}

// NyxGeoSite answers the domains (full names and suffixes alike; keywords
// and regular expressions are left out) of tag in the routing folder's
// geosite file, or nil when it is not there or does not read. Sorted.
func NyxGeoSite(dir, file, tag string) []string {
	tag = strings.ToLower(tag)
	sets, err := loadGeoSite(filepath.Join(dir, file), map[string]bool{tag: true})
	if err != nil || sets[tag] == nil {
		return nil
	}
	set := sets[tag]
	out := make([]string, 0, len(set.full)+len(set.suffix))
	for d := range set.suffix {
		out = append(out, d)
	}
	for d := range set.full {
		if _, dup := set.suffix[d]; !dup {
			out = append(out, d)
		}
	}
	sort.Strings(out)
	return out
}
