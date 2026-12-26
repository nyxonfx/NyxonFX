package mobile

// NyxonFX: how the Firefox (Mozilla) engine reaches Mozilla, the front hop
// (internal/saver/fronthop.go). Relay, the default, changes nothing: the
// engine runs exactly as upstream's. WARP and Public change the engine's
// network settings before it starts, and Relay puts back what the user had.
// The choice applies when the engine starts (Start); FrontHopSet answers
// whether a running engine must restart for it.
//
// Auto is the engine's own order (direct to Mozilla, then its WARP
// fallback) plus, when a public config is in the pool, the public hop
// after WARP is not enough: for now Auto runs as Relay with the engine's
// fallback, the safe default; Public is the reliable path.

import (
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"sync"

	"github.com/armanlife/arman-vpn-client/core/internal/config"
	"github.com/armanlife/arman-vpn-client/core/internal/logx"
	"github.com/armanlife/arman-vpn-client/core/internal/publicbox"
	"github.com/armanlife/arman-vpn-client/core/internal/saver"
)

var (
	hopMu     sync.Mutex
	hopRunner *publicbox.Runner
)

// hopTries bounds the pool's configs tried for the public hop at a start.
const hopTries = 5

// FrontHopState is the chosen mode and the one applied, as JSON:
// {"mode": "auto|relay|warp|public", "active": "relay|warp|public"}.
func FrontHopState(dataDir string) string {
	s := saver.LoadFrontHop(dataDir)
	b, _ := json.Marshal(map[string]string{"mode": s.Mode, "active": s.Active})
	return string(b)
}

// FrontHopSet chooses mode; it applies when the Firefox engine next starts.
// It answers true when the engine runs now (restart it to apply).
func FrontHopSet(dataDir, mode string) (bool, error) {
	if !saver.ValidFrontHop(mode) {
		return false, fmt.Errorf("unknown front hop %q", mode)
	}
	s := saver.LoadFrontHop(dataDir)
	s.Mode = mode
	if err := saver.SaveFrontHop(dataDir, s); err != nil {
		return false, err
	}
	return Running(), nil
}

// frontHopPrepare applies the chosen mode to the engine's settings at
// configPath before the engine starts. Relay with nothing to restore
// touches nothing. A failure leaves the settings as they were.
func frontHopPrepare(dataDir, configPath string) {
	s := saver.LoadFrontHop(dataDir)
	target := s.Mode
	if target == saver.FrontHopAuto {
		target = saver.FrontHopRelay
	}
	if target == saver.FrontHopRelay && s.Snapshot == nil {
		stopHop()
		return
	}
	if _, err := os.Stat(configPath); err != nil {
		return // first run: the engine writes its defaults
	}
	hopAddr := ""
	if target == saver.FrontHopPublic {
		addr, err := startHop(dataDir, &s)
		if err != nil {
			logx.Error("front hop: no public config err=%s; Mozilla is reached as the engine's settings say", logx.Err(err))
			target = saver.FrontHopRelay
		}
		hopAddr = addr
	}
	if target != saver.FrontHopPublic {
		stopHop()
	}
	cfg, _, err := config.Load(configPath)
	if err != nil {
		logx.Error("front hop: settings err=%s", logx.Err(err))
		return
	}
	cfg.Network = saver.ApplyFrontHop(&s, cfg.Network, target, hopAddr)
	if err := config.Save(configPath, cfg); err != nil {
		logx.Error("front hop: saving settings err=%s", logx.Err(err))
		return
	}
	_ = saver.SaveFrontHop(dataDir, s)
	logx.Info("front hop: %s", s.Active)
}

// startHop runs the pool's best config on the hop's address and answers
// that address.
func startHop(dataDir string, s *saver.FrontHopState) (string, error) {
	m, err := publicEngine()
	if err != nil {
		if err := PublicInit(dataDir, ""); err != nil {
			return "", err
		}
		if m, err = publicEngine(); err != nil {
			return "", err
		}
	}
	best := m.Pool().Best("")
	if len(best) == 0 {
		return "", errors.New("the public configs pool is empty (refresh it in Public configs)")
	}
	if s.Hop.Port == 0 || s.Hop.User == "" {
		port, err := publicbox.FreePort()
		if err != nil {
			return "", err
		}
		s.Hop = saver.HopSpec{Port: port, User: publicbox.RandomToken(8), Password: publicbox.RandomToken(16)}
	}
	hopMu.Lock()
	defer hopMu.Unlock()
	if hopRunner != nil {
		hopRunner.Stop()
	}
	hopRunner = publicbox.NewHopRunner(s.Hop.Port, s.Hop.User, s.Hop.Password, m.DNS)
	var last error
	for i, e := range best {
		if i >= hopTries {
			break
		}
		l, err := publicbox.ParseLink(e.URI)
		if err != nil {
			last = err
			continue
		}
		if err := hopRunner.Start(l); err != nil {
			last = err
			continue
		}
		addr, _, _ := hopRunner.Address()
		return addr, nil
	}
	hopRunner = nil
	if last == nil {
		last = errors.New("no config started")
	}
	return "", last
}

// stopHop ends the public hop, when it runs.
func stopHop() {
	hopMu.Lock()
	r := hopRunner
	hopRunner = nil
	hopMu.Unlock()
	if r != nil {
		r.Stop()
	}
}
