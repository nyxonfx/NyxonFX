// Package saver is NyxonFX's Data Saver ("half-price" mode): Iranian
// destinations go directly instead of through the tunnel, Iranian apps are
// left out of the VPN, and the bytes that went each way are counted per day,
// with an estimate of what the direct traffic saved.
//
// Iranian operators bill traffic to domestic services at a fraction of the
// international rate (about 37% for sites on the official domestic list and
// 24.8% for domestic messengers, 2026). Traffic inside a VPN is billed as
// international; Irancell (August 2026) bills ALL traffic as international
// while a VPN is on, so the saving is an estimate and may be zero there.
//
// The package is plain Go (no sing-box): the lists, the sing-box route rules
// built from them, the usage book and its math, the settings, and what
// worked on each network. internal/publicbox and core/mobile use it.
package saver

import (
	"context"
	_ "embed"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"net/http"
	"os"
	"path/filepath"
	"regexp"
	"sort"
	"strings"
	"time"
)

//go:embed lists.json
var defaultListsJSON []byte

// ListsFile is the remote copy of the lists in the app's data folder; it
// replaces the built-in lists while it reads well.
const ListsFile = "nyx-saver-lists.json"

// ListsURLs are where newer lists come from, tried in order: this
// repository's main branch, then its jsDelivr mirror.
var ListsURLs = []string{
	"https://raw.githubusercontent.com/nyxonfx/NyxonFX/main/core/internal/saver/lists.json",
	"https://cdn.jsdelivr.net/gh/nyxonfx/NyxonFX@main/core/internal/saver/lists.json",
}

// maxLists bounds a downloaded list file.
const maxLists = 256 << 10

// DefaultDomesticRate is the share of the international price a domestic
// byte costs (sites on the official list, 2026); messengers are cheaper
// still (24.8%), so this is the cautious figure.
const DefaultDomesticRate = 0.37

// Lists are the curated destinations and apps.
type Lists struct {
	Version int `json:"version"`
	// DomesticRate is the domestic price as a share of the international
	// one, for the estimate (0 < rate < 1).
	DomesticRate float64 `json:"domestic_rate"`
	// Domains are domain suffixes ("ir" is the whole top-level domain).
	Domains []string `json:"domains"`
	// Apps are package names; one ending in "." is a prefix.
	Apps []string `json:"apps"`
	// HeavyApps are apps with large background transfers (store updates,
	// photo backup), left out only when the user asks.
	HeavyApps []string `json:"heavy_apps"`
}

var (
	domainRE  = regexp.MustCompile(`^[a-z0-9]([a-z0-9-]*[a-z0-9])?(\.[a-z0-9]([a-z0-9-]*[a-z0-9])?)*$`)
	packageRE = regexp.MustCompile(`^[A-Za-z][A-Za-z0-9_]*(\.[A-Za-z0-9_]+)*\.?$`)
)

// Default are the built-in lists.
func Default() Lists {
	l, err := ParseLists(defaultListsJSON)
	if err != nil {
		panic("saver: built-in lists: " + err.Error())
	}
	return l
}

// ParseLists reads and checks a list file; entries that are not domains
// or package names are dropped, and a file with no domains is refused.
func ParseLists(data []byte) (Lists, error) {
	var l Lists
	if err := json.Unmarshal(data, &l); err != nil {
		return Lists{}, err
	}
	l.Domains = cleanDomains(l.Domains)
	l.Apps = cleanPackages(l.Apps)
	l.HeavyApps = cleanPackages(l.HeavyApps)
	if len(l.Domains) == 0 {
		return Lists{}, errors.New("no domains")
	}
	if l.DomesticRate <= 0 || l.DomesticRate >= 1 {
		l.DomesticRate = DefaultDomesticRate
	}
	return l, nil
}

func cleanDomains(in []string) []string {
	seen := map[string]bool{}
	var out []string
	for _, d := range in {
		d = strings.ToLower(strings.Trim(strings.TrimSpace(d), "."))
		d = strings.TrimPrefix(d, "domain:")
		if d == "" || seen[d] || !domainRE.MatchString(d) || len(d) > 253 {
			continue
		}
		seen[d] = true
		out = append(out, d)
	}
	return out
}

func cleanPackages(in []string) []string {
	seen := map[string]bool{}
	var out []string
	for _, p := range in {
		p = strings.TrimSpace(p)
		if p == "" || seen[p] || !packageRE.MatchString(p) || !strings.Contains(p, ".") {
			continue
		}
		seen[p] = true
		out = append(out, p)
	}
	return out
}

// LoadLists answers the data folder's downloaded lists, or the built-in
// ones when there are none or they do not read.
func LoadLists(dir string) Lists {
	if dir != "" {
		if b, err := os.ReadFile(filepath.Join(dir, ListsFile)); err == nil {
			if l, err := ParseLists(b); err == nil {
				return l
			}
		}
	}
	return Default()
}

// ListsDue reports whether the downloaded lists are missing or older than
// maxAge.
func ListsDue(dir string, maxAge time.Duration) bool {
	info, err := os.Stat(filepath.Join(dir, ListsFile))
	return err != nil || time.Since(info.ModTime()) > maxAge
}

// UpdateLists downloads the lists (ListsURLs, the first that reads well)
// into dir. A list older than the one there (by version) is not taken.
func UpdateLists(ctx context.Context, client *http.Client, dir string) error {
	var errs []error
	for _, u := range ListsURLs {
		b, err := fetch(ctx, client, u)
		if err == nil {
			var l Lists
			if l, err = ParseLists(b); err == nil {
				if cur := LoadLists(dir); cur.Version > l.Version {
					return nil
				}
				return writeFile(filepath.Join(dir, ListsFile), b)
			}
		}
		errs = append(errs, fmt.Errorf("%s: %w", u, err))
	}
	return errors.Join(errs...)
}

// SetLists stores lists given by the app (its remote configuration).
func SetLists(dir string, data []byte) (Lists, error) {
	l, err := ParseLists(data)
	if err != nil {
		return Lists{}, err
	}
	return l, writeFile(filepath.Join(dir, ListsFile), data)
}

func fetch(ctx context.Context, client *http.Client, u string) ([]byte, error) {
	req, err := http.NewRequestWithContext(ctx, http.MethodGet, u, nil)
	if err != nil {
		return nil, err
	}
	resp, err := client.Do(req)
	if err != nil {
		return nil, err
	}
	defer resp.Body.Close()
	if resp.StatusCode != http.StatusOK {
		return nil, fmt.Errorf("HTTP %d", resp.StatusCode)
	}
	b, err := io.ReadAll(io.LimitReader(resp.Body, maxLists+1))
	if err != nil {
		return nil, err
	}
	if len(b) > maxLists {
		return nil, errors.New("too large")
	}
	return b, nil
}

// MatchDomain reports whether host is one of the domains or under one.
func (l Lists) MatchDomain(host string) bool {
	host = strings.ToLower(strings.TrimSuffix(strings.TrimSpace(host), "."))
	if host == "" {
		return false
	}
	for _, d := range l.Domains {
		if host == d || strings.HasSuffix(host, "."+d) {
			return true
		}
	}
	return false
}

// matchPackage reports whether pkg is in patterns (a pattern ending in "."
// is a prefix).
func matchPackage(patterns []string, pkg string) bool {
	for _, p := range patterns {
		if strings.HasSuffix(p, ".") {
			if strings.HasPrefix(pkg, p) {
				return true
			}
		} else if pkg == p {
			return true
		}
	}
	return false
}

// AppsToExclude answers the installed packages the VPN leaves out: the
// Iranian apps (the lists' and extra, such as the routing region's
// downloaded list), and the heavy ones when heavy is set; never self.
// Sorted.
func (l Lists) AppsToExclude(installed []string, extra []string, heavy bool, self string) []string {
	patterns := append(append([]string(nil), l.Apps...), cleanPackages(extra)...)
	var out []string
	seen := map[string]bool{}
	for _, pkg := range installed {
		pkg = strings.TrimSpace(pkg)
		if pkg == "" || pkg == self || seen[pkg] {
			continue
		}
		if matchPackage(patterns, pkg) || (heavy && matchPackage(l.HeavyApps, pkg)) {
			seen[pkg] = true
			out = append(out, pkg)
		}
	}
	sort.Strings(out)
	return out
}

// writeFile writes atomically, readable by this app only.
func writeFile(path string, b []byte) error {
	if err := os.MkdirAll(filepath.Dir(path), 0o700); err != nil {
		return err
	}
	tmp := path + ".tmp"
	if err := os.WriteFile(tmp, b, 0o600); err != nil {
		return err
	}
	return os.Rename(tmp, path)
}
