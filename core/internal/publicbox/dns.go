package publicbox

import (
	"context"
	"net"
	"strings"
	"sync"
	"time"
)

// FallbackDNS is used after the phone's own DNS servers.
var FallbackDNS = []string{"1.1.1.1", "8.8.8.8"}

// DNSPicker chooses the DNS server sing-box resolves server names with:
// the first of the phone's servers (Android passes them) and then
// FallbackDNS that answers.
type DNSPicker struct {
	mu      sync.Mutex
	servers []string
	chosen  string
	at      time.Time
	probe   func(server string) bool
}

// NewDNSPicker starts with FallbackDNS only.
func NewDNSPicker() *DNSPicker { return &DNSPicker{probe: probeDNS} }

// Set takes the phone's DNS servers (addresses, without ports); the
// fallbacks follow them.
func (d *DNSPicker) Set(phone []string) {
	d.mu.Lock()
	defer d.mu.Unlock()
	var list []string
	seen := map[string]bool{}
	for _, s := range append(append([]string{}, phone...), FallbackDNS...) {
		s = strings.Trim(strings.TrimSpace(s), "[]")
		if net.ParseIP(s) == nil || seen[s] {
			continue
		}
		// The VPN's own DNS address answers through the VPN, which is us.
		if strings.HasPrefix(s, "172.19.0.") {
			continue
		}
		seen[s] = true
		list = append(list, s)
	}
	d.servers = list
	d.chosen = ""
}

// Get is the server to use now; it asks again every few minutes.
func (d *DNSPicker) Get() string {
	d.mu.Lock()
	if d.chosen != "" && time.Since(d.at) < 5*time.Minute {
		c := d.chosen
		d.mu.Unlock()
		return c
	}
	servers := d.servers
	if len(servers) == 0 {
		servers = FallbackDNS
	}
	probe := d.probe
	d.mu.Unlock()
	chosen := servers[0]
	for _, s := range servers {
		if probe(s) {
			chosen = s
			break
		}
	}
	d.mu.Lock()
	d.chosen, d.at = chosen, time.Now()
	d.mu.Unlock()
	return chosen
}

// Resolver resolves with server.
func Resolver(server string) *net.Resolver {
	return &net.Resolver{
		PreferGo: true,
		Dial: func(ctx context.Context, network, _ string) (net.Conn, error) {
			var dialer net.Dialer
			return dialer.DialContext(ctx, "udp", net.JoinHostPort(server, "53"))
		},
	}
}

func probeDNS(server string) bool {
	ctx, cancel := context.WithTimeout(context.Background(), 2*time.Second)
	defer cancel()
	addrs, err := Resolver(server).LookupHost(ctx, "www.gstatic.com")
	return err == nil && len(addrs) > 0
}
