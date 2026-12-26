package mobile

// NyxonFX Data Saver (internal/saver) for the public configs engine: with
// it on, Iranian destinations leave the VPN's sing-box directly (they are
// billed as domestic by most operators) and known Iranian apps are left
// out of the VPN; with it off, the bytes are only counted. Off by default.
//
// The app process is outside its own VPN (PublicVpnService leaves its own
// package out), so sing-box's direct outbound reaches the network as is.

import (
	"encoding/json"
	"path/filepath"
	"strings"
	"sync"
	"time"

	"github.com/armanlife/arman-vpn-client/core/internal/logx"
	"github.com/armanlife/arman-vpn-client/core/internal/publicbox"
	"github.com/armanlife/arman-vpn-client/core/internal/routing"
	"github.com/armanlife/arman-vpn-client/core/internal/saver"
)

var (
	saverMu    sync.Mutex
	saverDir   string
	saverMeter *saver.Meter
	saverLists saver.Lists
)

// saverFlushEvery is how often the counters are written to the usage book.
const saverFlushEvery = time.Minute

// saverSetup starts Data Saver's meter in dir, once (PublicInit).
func saverSetup(dir string) {
	saverMu.Lock()
	if saverMeter != nil {
		saverMu.Unlock()
		return
	}
	saverDir = dir
	saverMeter = saver.NewMeter(dir)
	saverLists = saver.LoadLists(dir)
	m := saverMeter
	saverMu.Unlock()
	applySaverRuntime()
	go func() {
		t := time.NewTicker(saverFlushEvery)
		defer t.Stop()
		for range t.C {
			m.Flush(time.Now())
			_ = m.Save(dir)
		}
	}()
}

// saverRoutingDir is the Firefox engine's routing folder (geoip.dat and
// geosite.dat, when it downloaded them), in the shared data folder.
func saverRoutingDir(dir string) string { return filepath.Join(dir, "routing") }

// applySaverRuntime hands the settings' rules and the meter to the next
// sing-box start.
func applySaverRuntime() {
	saverMu.Lock()
	dir, m, lists := saverDir, saverMeter, saverLists
	saverMu.Unlock()
	if dir == "" {
		return
	}
	rt := &publicbox.SaverRuntime{Lists: lists, Meter: m}
	if saver.LoadSettings(dir).Enabled {
		rdir := saverRoutingDir(dir)
		r := saver.RouteFor(lists,
			routing.NyxGeoSite(rdir, routing.GeoSiteFile, "ir"),
			routing.NyxGeoIP(rdir, "ir"))
		rt.Route = &r
	}
	publicbox.SetSaver(rt)
}

func saverDirNow() string {
	saverMu.Lock()
	defer saverMu.Unlock()
	return saverDir
}

// SaverSettings are Data Saver's settings as JSON (saver.Settings).
func SaverSettings() string {
	s := saver.Settings{}
	if dir := saverDirNow(); dir != "" {
		s = saver.LoadSettings(dir)
	}
	b, _ := json.Marshal(map[string]any{"enabled": s.Enabled, "heavy_apps": s.HeavyApps, "alert": s.AlertOn()})
	return string(b)
}

// SaverSetSettings merges the JSON object settingsJSON into the settings and
// saves them. A running public config restarts (the VPN stays up) so the
// new rules apply; the apps left out of the VPN change on its next start.
func SaverSetSettings(settingsJSON string) (string, error) {
	dir := saverDirNow()
	if dir == "" {
		return "", errNoPublicInit
	}
	before := saver.LoadSettings(dir).Enabled
	s, err := saver.SaveSettings(dir, []byte(settingsJSON))
	if err != nil {
		return "", err
	}
	applySaverRuntime()
	if s.Enabled != before {
		if m, err := publicEngine(); err == nil && m.Running() {
			go func() {
				if err := m.Reload(); err != nil {
					logx.Error("data saver: reload err=%s", logx.Err(err))
				}
			}()
		}
	}
	return SaverSettings(), nil
}

// SaverUsage is today's and this month's bytes, through the tunnel and
// direct, with the saved estimate, as JSON (saver.Summary).
func SaverUsage() string {
	saverMu.Lock()
	m, lists := saverMeter, saverLists
	saverMu.Unlock()
	if m == nil {
		return `{"today":{},"month":{},"rate":0.37,"leaks":[]}`
	}
	b, _ := json.Marshal(m.Summary(time.Now(), lists.DomesticRate))
	return string(b)
}

// SaverResetUsage forgets the counted days.
func SaverResetUsage() error {
	saverMu.Lock()
	m, dir := saverMeter, saverDir
	saverMu.Unlock()
	if m == nil {
		return errNoPublicInit
	}
	return m.Reset(dir)
}

// SaverExcludedApps answers, one per line, the installed packages (one per
// line in installed) the VPN leaves out with Data Saver on; nothing when
// it is off. self is the app's own package.
func SaverExcludedApps(installed, self string) string {
	dir := saverDirNow()
	if dir == "" {
		return ""
	}
	s := saver.LoadSettings(dir)
	if !s.Enabled {
		return ""
	}
	saverMu.Lock()
	lists := saverLists
	saverMu.Unlock()
	return strings.Join(lists.AppsToExclude(strings.Split(installed, "\n"), nil, s.HeavyApps, self), "\n")
}
