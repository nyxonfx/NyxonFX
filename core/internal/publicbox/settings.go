package publicbox

import (
	"encoding/json"
	"os"
	"path/filepath"
	"time"
)

// Settings are the public configs' engine settings, kept as JSON in the
// app's data folder (nyx-public-settings.json). Zero values take the
// defaults.
type Settings struct {
	// AutoSwitch moves to another config when the running one is slow or
	// fails.
	AutoSwitch bool `json:"auto_switch"`
	// CheckIntervalSec: how often the running config is tested.
	CheckIntervalSec int `json:"check_interval_sec"`
	// MaxDelayMS: slower than this counts as slow.
	MaxDelayMS int `json:"max_delay_ms"`
	// SlowChecks slow tests in a row, or FailChecks failed ones, switch.
	SlowChecks int `json:"slow_checks"`
	FailChecks int `json:"fail_checks"`
	// CooldownSec: the least time between two switches.
	CooldownSec int `json:"cooldown_sec"`
	// RefreshMin: how often the pool is fetched and tested again.
	RefreshMin int `json:"refresh_min"`
	// TestURL is what a delay test requests.
	TestURL string `json:"test_url"`
	// TestTimeoutMS: how long one test waits.
	TestTimeoutMS int `json:"test_timeout_ms"`
	// Concurrency: tests at once.
	Concurrency int `json:"concurrency"`
	// MaxTest: how many configs a refresh tests fully (after a quick
	// reachability check of the rest).
	MaxTest int `json:"max_test"`
	// PerCountry: the best configs kept per country.
	PerCountry int `json:"per_country"`
	// Country: the exit country the automatic choice prefers ("" for the
	// fastest anywhere).
	Country string `json:"country"`
	// Sources: subscription URLs; empty for the built-in list.
	Sources []string `json:"sources,omitempty"`
	// Stealth splits the running config's TLS handshake (stealth.go);
	// NyxonFX Advanced features, off by default.
	Stealth bool `json:"stealth,omitempty"`
}

// DefaultSettings are the engine's own.
func DefaultSettings() Settings {
	return Settings{
		AutoSwitch: true,
		// A config over 200 ms for three checks in a row (45 s), or failing
		// twice (30 s), is switched away from; at most once a minute, so
		// the VPN does not flap between two slow configs.
		CheckIntervalSec: 15,
		MaxDelayMS:       200,
		SlowChecks:       3,
		FailChecks:       2,
		CooldownSec:      60,
		RefreshMin:       45,
		TestURL:          DefaultTestURL,
		TestTimeoutMS:    6000,
		Concurrency:      24,
		MaxTest:          240,
		PerCountry:       8,
	}
}

// normalized fills zero or out-of-range values with the defaults.
func (s Settings) normalized() Settings {
	d := DefaultSettings()
	fix := func(v *int, lo, hi, def int) {
		if *v < lo || *v > hi {
			*v = def
		}
	}
	fix(&s.CheckIntervalSec, 10, 600, d.CheckIntervalSec)
	fix(&s.MaxDelayMS, 50, 5000, d.MaxDelayMS)
	fix(&s.SlowChecks, 1, 20, d.SlowChecks)
	fix(&s.FailChecks, 1, 20, d.FailChecks)
	fix(&s.CooldownSec, 0, 3600, d.CooldownSec)
	fix(&s.RefreshMin, 5, 24*60, d.RefreshMin)
	fix(&s.TestTimeoutMS, 1000, 30000, d.TestTimeoutMS)
	fix(&s.Concurrency, 1, 64, d.Concurrency)
	fix(&s.MaxTest, 10, 2000, d.MaxTest)
	fix(&s.PerCountry, 1, 50, d.PerCountry)
	if s.TestURL == "" {
		s.TestURL = d.TestURL
	}
	if len(s.Country) != 2 {
		s.Country = ""
	}
	return s
}

func (s Settings) timeout() time.Duration { return time.Duration(s.TestTimeoutMS) * time.Millisecond }

const settingsFile = "nyx-public-settings.json"

func loadSettings(dir string) Settings {
	s := DefaultSettings()
	if b, err := os.ReadFile(filepath.Join(dir, settingsFile)); err == nil {
		_ = json.Unmarshal(b, &s)
	}
	return s.normalized()
}

func saveSettings(dir string, s Settings) error {
	b, err := json.MarshalIndent(s, "", "  ")
	if err != nil {
		return err
	}
	return writeAtomic(filepath.Join(dir, settingsFile), b)
}

// writeAtomic writes through a temporary file, so a crash leaves the old
// file or the new one.
func writeAtomic(path string, b []byte) error {
	if err := os.MkdirAll(filepath.Dir(path), 0o700); err != nil {
		return err
	}
	tmp := path + ".tmp"
	if err := os.WriteFile(tmp, b, 0o600); err != nil {
		return err
	}
	return os.Rename(tmp, path)
}
