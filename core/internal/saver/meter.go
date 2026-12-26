package saver

import (
	"encoding/json"
	"os"
	"path/filepath"
	"sort"
	"strings"
	"sync"
	"sync/atomic"
	"time"
)

// UsageFile keeps the per-day counts.
const UsageFile = "nyx-saver-usage.json"

// keepDays is how many days the book keeps: this month and the last.
const keepDays = 62

// Bytes is what was sent (up) and received (down).
type Bytes struct {
	Up   int64 `json:"up"`
	Down int64 `json:"down"`
}

// Total is up and down together.
func (b Bytes) Total() int64 { return b.Up + b.Down }

func (b *Bytes) add(o Bytes) {
	b.Up += o.Up
	b.Down += o.Down
}

// Day is one day's use: through the tunnel (billed as international) and
// directly (domestic, when the operator bills it so).
type Day struct {
	Tunnel Bytes `json:"tunnel"`
	Direct Bytes `json:"direct"`
	// Leaks are known Iranian sites that went through the tunnel, with
	// how many connections.
	Leaks map[string]int `json:"leaks,omitempty"`
}

// Book is the days by date (YYYY-MM-DD, local time).
type Book struct {
	Days map[string]*Day `json:"days"`
}

func dateOf(t time.Time) string { return t.Format("2006-01-02") }

func (b *Book) day(date string) *Day {
	if b.Days == nil {
		b.Days = map[string]*Day{}
	}
	d := b.Days[date]
	if d == nil {
		d = &Day{}
		b.Days[date] = d
	}
	return d
}

// prune drops days older than keepDays before now.
func (b *Book) prune(now time.Time) {
	cut := dateOf(now.AddDate(0, 0, -keepDays))
	for k := range b.Days {
		if k < cut {
			delete(b.Days, k)
		}
	}
}

// Meter counts the bytes of the running engine. The counters are what
// sing-box's connections add to; Flush moves them into the book.
type Meter struct {
	TunnelUp, TunnelDown, DirectUp, DirectDown atomic.Int64

	mu    sync.Mutex
	book  Book
	leaks map[string]int // since the last Flush
	dirty bool
}

// NewMeter starts from the book saved in dir.
func NewMeter(dir string) *Meter {
	m := &Meter{leaks: map[string]int{}}
	if b, err := os.ReadFile(filepath.Join(dir, UsageFile)); err == nil {
		_ = json.Unmarshal(b, &m.book)
	}
	if m.book.Days == nil {
		m.book.Days = map[string]*Day{}
	}
	return m
}

// Leak notes a known Iranian site that went through the tunnel.
func (m *Meter) Leak(site string) {
	if site == "" {
		return
	}
	m.mu.Lock()
	m.leaks[site]++
	m.mu.Unlock()
}

// Flush adds what the counters gained to now's day.
func (m *Meter) Flush(now time.Time) {
	add := Day{
		Tunnel: Bytes{Up: m.TunnelUp.Swap(0), Down: m.TunnelDown.Swap(0)},
		Direct: Bytes{Up: m.DirectUp.Swap(0), Down: m.DirectDown.Swap(0)},
	}
	m.mu.Lock()
	defer m.mu.Unlock()
	if add.Tunnel.Total() == 0 && add.Direct.Total() == 0 && len(m.leaks) == 0 {
		return
	}
	d := m.book.day(dateOf(now))
	d.Tunnel.add(add.Tunnel)
	d.Direct.add(add.Direct)
	if len(m.leaks) > 0 {
		if d.Leaks == nil {
			d.Leaks = map[string]int{}
		}
		for k, v := range m.leaks {
			// Keep a day's list short.
			if _, ok := d.Leaks[k]; ok || len(d.Leaks) < 50 {
				d.Leaks[k] += v
			}
		}
		m.leaks = map[string]int{}
	}
	m.book.prune(now)
	m.dirty = true
}

// Save writes the book when it changed.
func (m *Meter) Save(dir string) error {
	m.mu.Lock()
	if !m.dirty {
		m.mu.Unlock()
		return nil
	}
	b, err := json.Marshal(m.book)
	m.dirty = false
	m.mu.Unlock()
	if err != nil {
		return err
	}
	return writeFile(filepath.Join(dir, UsageFile), b)
}

// Reset forgets every day.
func (m *Meter) Reset(dir string) error {
	m.mu.Lock()
	m.book = Book{Days: map[string]*Day{}}
	m.leaks = map[string]int{}
	m.dirty = true
	m.mu.Unlock()
	return m.Save(dir)
}

// Summary is what the dashboard card shows.
type Summary struct {
	Today Period `json:"today"`
	Month Period `json:"month"`
	// Rate is the domestic share of the international price the estimate
	// uses.
	Rate float64 `json:"rate"`
	// Leaks are today's known Iranian sites that went through the tunnel,
	// most connections first.
	Leaks []string `json:"leaks"`
}

// Period is a day's or a month's use and its estimate.
type Period struct {
	Tunnel Bytes `json:"tunnel"`
	Direct Bytes `json:"direct"`
	// SavedBytes estimates the international quota the direct bytes did
	// not use: SavedEstimate.
	SavedBytes int64 `json:"saved_bytes"`
}

// SavedEstimate is how much international-priced volume the direct bytes
// spared: each direct byte costs rate of an international one instead of
// a whole one, so direct*(1-rate). Only an estimate: the operator decides
// what is domestic, and Irancell bills everything as international while a
// VPN is on.
func SavedEstimate(direct int64, rate float64) int64 {
	if direct <= 0 || rate <= 0 || rate >= 1 {
		return 0
	}
	return int64(float64(direct) * (1 - rate))
}

// Summary sums today and this month (with what the counters hold now) at
// rate.
func (m *Meter) Summary(now time.Time, rate float64) Summary {
	m.Flush(now)
	m.mu.Lock()
	defer m.mu.Unlock()
	return summarize(m.book, now, rate)
}

func summarize(b Book, now time.Time, rate float64) Summary {
	if rate <= 0 || rate >= 1 {
		rate = DefaultDomesticRate
	}
	s := Summary{Rate: rate, Leaks: []string{}}
	today, month := dateOf(now), now.Format("2006-01")
	for date, d := range b.Days {
		if d == nil {
			continue
		}
		if strings.HasPrefix(date, month) {
			s.Month.Tunnel.add(d.Tunnel)
			s.Month.Direct.add(d.Direct)
		}
		if date == today {
			s.Today.Tunnel.add(d.Tunnel)
			s.Today.Direct.add(d.Direct)
			for k := range d.Leaks {
				s.Leaks = append(s.Leaks, k)
			}
			leaks := d.Leaks
			sort.Slice(s.Leaks, func(i, j int) bool {
				if leaks[s.Leaks[i]] != leaks[s.Leaks[j]] {
					return leaks[s.Leaks[i]] > leaks[s.Leaks[j]]
				}
				return s.Leaks[i] < s.Leaks[j]
			})
		}
	}
	s.Today.SavedBytes = SavedEstimate(s.Today.Direct.Total(), rate)
	s.Month.SavedBytes = SavedEstimate(s.Month.Direct.Total(), rate)
	return s
}

// Site is the name to show for host when it matches the lists: the list's
// entry, or for a host under a whole top-level domain ("ir") its last two
// labels. "" when it does not match.
func (l Lists) Site(host string) string {
	host = strings.ToLower(strings.TrimSuffix(strings.TrimSpace(host), "."))
	if host == "" {
		return ""
	}
	for _, d := range l.Domains {
		if host == d || strings.HasSuffix(host, "."+d) {
			if strings.Contains(d, ".") {
				return d
			}
			labels := strings.Split(host, ".")
			if len(labels) >= 2 {
				return strings.Join(labels[len(labels)-2:], ".")
			}
			return host
		}
	}
	return ""
}
