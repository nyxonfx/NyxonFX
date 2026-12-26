package publicbox

// NyxonFX Data Saver in the public configs engine: route rules that send
// Iranian destinations to a direct outbound (internal/saver), and a
// connection tracker that counts the bytes through the tunnel and direct,
// and notes known Iranian sites that went through the tunnel. Only the
// engine's own runner (the VPN's inbound) takes them; tests and the Firefox
// front hop do not.

import (
	"context"
	"errors"
	"net"
	"sync/atomic"

	"github.com/armanlife/arman-vpn-client/core/internal/saver"
	"github.com/sagernet/sing-box/adapter"
	"github.com/sagernet/sing-tun"
	"github.com/sagernet/sing/common/bufio"
	M "github.com/sagernet/sing/common/metadata"
	N "github.com/sagernet/sing/common/network"
)

// SaverRuntime is what the runner's sing-box takes from Data Saver.
type SaverRuntime struct {
	// Route, when set, sends its destinations directly (Data Saver on).
	Route *saver.Route
	// Lists name the sites a leak is noted for.
	Lists saver.Lists
	// Meter counts the bytes; nil counts nothing.
	Meter *saver.Meter
}

var saverRuntime atomic.Pointer[SaverRuntime]

// SetSaver sets what the next sing-box start takes (nil: nothing). A
// running config keeps its rules until it restarts (Manager.Reload).
func SetSaver(rt *SaverRuntime) { saverRuntime.Store(rt) }

// applySaver adds Data Saver's rules to a runner's options.
func applySaver(options map[string]any) {
	rt := saverRuntime.Load()
	if rt == nil || rt.Route == nil {
		return
	}
	rt.Route.Apply(options)
}

// trackSaver counts a runner's connections.
func trackSaver(router adapter.Router) {
	rt := saverRuntime.Load()
	if rt == nil || rt.Meter == nil || router == nil {
		return
	}
	router.AppendTracker(&saverTracker{rt: rt})
}

type saverTracker struct{ rt *SaverRuntime }

var _ adapter.ConnectionTracker = (*saverTracker)(nil)

// counters answers the up and down counters for a connection to outbound,
// noting a leak.
func (t *saverTracker) counters(metadata adapter.InboundContext, outbound adapter.Outbound) (up, down *atomic.Int64) {
	m := t.rt.Meter
	if outbound != nil && outbound.Tag() == saver.DirectTag {
		return &m.DirectUp, &m.DirectDown
	}
	host := metadata.Destination.Fqdn
	if host == "" {
		host = metadata.Domain
	}
	if site := t.rt.Lists.Site(host); site != "" {
		m.Leak(site)
	}
	return &m.TunnelUp, &m.TunnelDown
}

func (t *saverTracker) RoutedConnection(_ context.Context, conn net.Conn, metadata adapter.InboundContext, _ adapter.Rule, outbound adapter.Outbound) net.Conn {
	up, down := t.counters(metadata, outbound)
	// Read from the inbound's side is what the app sends.
	return bufio.NewInt64CounterConn(conn, []*atomic.Int64{up}, []*atomic.Int64{down})
}

func (t *saverTracker) RoutedPacketConnection(_ context.Context, conn N.PacketConn, metadata adapter.InboundContext, _ adapter.Rule, outbound adapter.Outbound) N.PacketConn {
	up, down := t.counters(metadata, outbound)
	return bufio.NewInt64CounterPacketConn(conn, []*atomic.Int64{up}, nil, []*atomic.Int64{down}, nil)
}

func (t *saverTracker) RoutedFlow(context.Context, adapter.InboundContext, adapter.Rule, adapter.Outbound) tun.FlowTracker {
	return nil
}

// Reload restarts the running config on the same port, so new Data Saver
// rules take effect; the VPN and its tunnel stay up. Nothing runs: nil.
func (m *Manager) Reload() error {
	m.mu.Lock()
	r := m.runner
	m.mu.Unlock()
	if r == nil {
		return nil
	}
	l := r.Current()
	if l == nil {
		return nil
	}
	return r.Start(l)
}

// NewHopRunner is a runner on a fixed port and credentials, without Data
// Saver: the Firefox engine's front hop (its upstream SOCKS5 proxy), kept
// on the same address across runs so the engine's saved setting stays
// right.
func NewHopRunner(port int, user, password string, dns func() string) *Runner {
	if dns == nil {
		dns = func() string { return "1.1.1.1" }
	}
	return &Runner{spec: inboundSpec{port: port, user: user, password: password}, resolver: dns}
}

// FreePort is a free TCP port on loopback.
func FreePort() (int, error) { return freePort() }

// RandomToken is a random token of n bytes, in text.
func RandomToken(n int) string { return randomToken(n) }

// DialContext connects to addr ("host:port") through the running config.
func (r *Runner) DialContext(ctx context.Context, network, addr string) (net.Conn, error) {
	d := r.dialer()
	if d == nil {
		return nil, errors.New("not running")
	}
	return d.DialContext(ctx, network, M.ParseSocksaddr(addr))
}

// DialContext connects to addr through the config the VPN runs now.
func (m *Manager) DialContext(ctx context.Context, network, addr string) (net.Conn, error) {
	m.mu.Lock()
	r := m.runner
	m.mu.Unlock()
	if r == nil {
		return nil, errors.New("not running")
	}
	return r.DialContext(ctx, network, addr)
}
