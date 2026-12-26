package saver

import (
	"encoding/json"
	"os"
	"path/filepath"

	"github.com/armanlife/arman-vpn-client/core/internal/config"
)

// The ways the Firefox (Mozilla) engine reaches Mozilla: the front hop.
const (
	// FrontHopRelay is the engine as it is (the default): it connects to
	// Mozilla directly, falls back to WARP as its settings say, and its
	// control-plane requests use the shared relay pool. NyxonFX changes
	// nothing in this mode.
	FrontHopRelay = "relay"
	// FrontHopWarp reaches Mozilla through Cloudflare WARP from the start
	// (network.warp_enabled and network.warp_always).
	FrontHopWarp = "warp"
	// FrontHopPublic reaches Mozilla through a public config: a sing-box of
	// its own on 127.0.0.1 used as the engine's upstream SOCKS5 proxy
	// (network.upstream_proxy*), so Mozilla sees the config's exit.
	FrontHopPublic = "public"
	// FrontHopAuto tries relay, then WARP, then a public config, starting
	// with what last worked on the network.
	FrontHopAuto = "auto"
)

// FrontHopModes are the modes in the order Auto tries them.
var FrontHopModes = []string{FrontHopRelay, FrontHopWarp, FrontHopPublic}

// ValidFrontHop reports whether mode is a mode (Auto included).
func ValidFrontHop(mode string) bool {
	switch mode {
	case FrontHopRelay, FrontHopWarp, FrontHopPublic, FrontHopAuto:
		return true
	}
	return false
}

// FrontHopFile keeps FrontHopState.
const FrontHopFile = "nyx-fronthop.json"

// NetworkSnapshot is what the modes change in network settings, as the
// user had it before NyxonFX changed them; going back to relay restores
// it.
type NetworkSnapshot struct {
	WarpEnabled           bool   `json:"warp_enabled"`
	WarpAlways            bool   `json:"warp_always"`
	UpstreamProxyEnabled  bool   `json:"upstream_proxy_enabled"`
	UpstreamProxyType     string `json:"upstream_proxy_type"`
	UpstreamProxy         string `json:"upstream_proxy"`
	UpstreamProxyUsername string `json:"upstream_proxy_username"`
	UpstreamProxyPassword string `json:"upstream_proxy_password"`
}

func snapshotOf(n config.Network) NetworkSnapshot {
	return NetworkSnapshot{
		WarpEnabled: n.WarpEnabled, WarpAlways: n.WarpAlways,
		UpstreamProxyEnabled: n.UpstreamProxyEnabled, UpstreamProxyType: n.UpstreamProxyType,
		UpstreamProxy: n.UpstreamProxy, UpstreamProxyUsername: n.UpstreamProxyUsername,
		UpstreamProxyPassword: n.UpstreamProxyPassword,
	}
}

func (s NetworkSnapshot) restore(n config.Network) config.Network {
	n.WarpEnabled, n.WarpAlways = s.WarpEnabled, s.WarpAlways
	n.UpstreamProxyEnabled, n.UpstreamProxyType = s.UpstreamProxyEnabled, s.UpstreamProxyType
	n.UpstreamProxy, n.UpstreamProxyUsername, n.UpstreamProxyPassword = s.UpstreamProxy, s.UpstreamProxyUsername, s.UpstreamProxyPassword
	return n
}

// HopSpec is the front hop's local inbound, kept across runs so the
// engine's saved upstream proxy stays right.
type HopSpec struct {
	Port     int    `json:"port"`
	User     string `json:"user"`
	Password string `json:"password"`
}

// FrontHopState is the chosen mode, the mode applied now, and what to
// restore.
type FrontHopState struct {
	Mode     string           `json:"mode"`
	Active   string           `json:"active"`
	Snapshot *NetworkSnapshot `json:"snapshot,omitempty"`
	Hop      HopSpec          `json:"hop"`
}

// LoadFrontHop reads the state; missing is relay (the default).
func LoadFrontHop(dir string) FrontHopState {
	var s FrontHopState
	if b, err := os.ReadFile(filepath.Join(dir, FrontHopFile)); err == nil {
		_ = json.Unmarshal(b, &s)
	}
	if !ValidFrontHop(s.Mode) {
		s.Mode = FrontHopRelay
	}
	if s.Active != FrontHopWarp && s.Active != FrontHopPublic {
		s.Active = FrontHopRelay
	}
	return s
}

// SaveFrontHop writes the state.
func SaveFrontHop(dir string, s FrontHopState) error {
	b, err := json.Marshal(s)
	if err != nil {
		return err
	}
	return writeFile(filepath.Join(dir, FrontHopFile), b)
}

// ApplyFrontHop answers n with mode active (relay, warp or public) applied,
// and updates s (Active, Snapshot). hopAddr ("127.0.0.1:port") is the
// front hop's inbound for public. Relay puts back what the user had
// before the first other mode, and changes nothing when nothing was
// changed: the engine then runs exactly as upstream's.
func ApplyFrontHop(s *FrontHopState, n config.Network, active, hopAddr string) config.Network {
	if active == FrontHopRelay || (active != FrontHopWarp && active != FrontHopPublic) {
		if s.Snapshot != nil {
			n = s.Snapshot.restore(n)
			s.Snapshot = nil
		}
		s.Active = FrontHopRelay
		return n
	}
	if s.Snapshot == nil {
		snap := snapshotOf(n)
		s.Snapshot = &snap
	}
	n = s.Snapshot.restore(n)
	switch active {
	case FrontHopWarp:
		n.WarpEnabled, n.WarpAlways = true, true
		// The engine prefers an upstream proxy over WARP.
		n.UpstreamProxyEnabled = false
	case FrontHopPublic:
		n.UpstreamProxyEnabled = true
		n.UpstreamProxyType = config.UpstreamSOCKS5
		n.UpstreamProxy = hopAddr
		n.UpstreamProxyUsername, n.UpstreamProxyPassword = s.Hop.User, s.Hop.Password
	}
	s.Active = active
	return n
}

// AutoOrder is the order Auto tries the modes in: what worked on this
// network first, then FrontHopModes.
func AutoOrder(remembered string) []string {
	out := []string{}
	if remembered == FrontHopWarp || remembered == FrontHopPublic || remembered == FrontHopRelay {
		out = append(out, remembered)
	}
	for _, m := range FrontHopModes {
		if m != remembered {
			out = append(out, m)
		}
	}
	return out
}
