package saver

import (
	"encoding/json"
	"os"
	"path/filepath"
	"sort"
	"strings"
	"sync"
	"time"
)

// MemoFile keeps what worked on each network.
const MemoFile = "nyx-networks.json"

// maxNetworks bounds the networks remembered (the oldest go).
const maxNetworks = 40

// NetworkMemo is what last worked on one network.
type NetworkMemo struct {
	// PublicURI is the public config that last connected here.
	PublicURI string `json:"public_uri,omitempty"`
	// FrontHop is the way to Mozilla that last connected here (FrontHop*).
	FrontHop string `json:"front_hop,omitempty"`
	// HopURI is the public config the Firefox front hop last used here.
	HopURI string    `json:"hop_uri,omitempty"`
	At     time.Time `json:"at"`
}

// Memo is the remembered networks, by key. Android cannot read the Wi-Fi
// name without the location permission, so the key is the network's kind
// and what identifies it without one: "cell:<MCC-MNC>:<carrier>" or
// "wifi:<gateway>" (NetworkKey).
type Memo struct {
	mu   sync.Mutex
	dir  string
	nets map[string]NetworkMemo
}

var (
	memoMu    sync.Mutex
	memoByDir = map[string]*Memo{}
)

// MemoFor is the memo kept in dir, read once.
func MemoFor(dir string) *Memo {
	memoMu.Lock()
	defer memoMu.Unlock()
	if m := memoByDir[dir]; m != nil {
		return m
	}
	m := &Memo{dir: dir, nets: map[string]NetworkMemo{}}
	if b, err := os.ReadFile(filepath.Join(dir, MemoFile)); err == nil {
		_ = json.Unmarshal(b, &m.nets)
		if m.nets == nil {
			m.nets = map[string]NetworkMemo{}
		}
	}
	memoByDir[dir] = m
	return m
}

// NetworkKey builds a key from what Android tells without the location
// permission: transport ("wifi", "cell", "ethernet"...) and an identifier
// (the carrier's MCC-MNC and name, or the Wi-Fi gateway's address). ""
// when there is nothing to key by.
func NetworkKey(transport, id string) string {
	transport = strings.ToLower(strings.TrimSpace(transport))
	id = strings.ToLower(strings.TrimSpace(id))
	if transport == "" {
		return ""
	}
	if id == "" {
		return transport
	}
	return transport + ":" + id
}

// Get is what worked on network key.
func (m *Memo) Get(key string) (NetworkMemo, bool) {
	if key == "" {
		return NetworkMemo{}, false
	}
	m.mu.Lock()
	defer m.mu.Unlock()
	n, ok := m.nets[key]
	return n, ok
}

// Update changes network key's memo with edit and saves.
func (m *Memo) Update(key string, edit func(*NetworkMemo)) {
	if key == "" {
		return
	}
	m.mu.Lock()
	n := m.nets[key]
	edit(&n)
	n.At = time.Now()
	m.nets[key] = n
	if len(m.nets) > maxNetworks {
		keys := make([]string, 0, len(m.nets))
		for k := range m.nets {
			keys = append(keys, k)
		}
		sort.Slice(keys, func(i, j int) bool { return m.nets[keys[i]].At.Before(m.nets[keys[j]].At) })
		for _, k := range keys[:len(m.nets)-maxNetworks] {
			delete(m.nets, k)
		}
	}
	b, _ := json.Marshal(m.nets)
	m.mu.Unlock()
	_ = writeFile(filepath.Join(m.dir, MemoFile), b)
}
