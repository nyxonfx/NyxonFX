package saver

import (
	"context"
	"net"
	"net/netip"
	"time"
)

// blockPages are the addresses Iran's filter answers a filtered name with
// (its "peyvandha" block page).
var blockPages = []netip.Addr{
	netip.MustParseAddr("10.10.34.34"),
	netip.MustParseAddr("10.10.34.35"),
	netip.MustParseAddr("10.10.34.36"),
}

// IsBlockPage reports whether addr is one of Iran's block page addresses.
func IsBlockPage(addr netip.Addr) bool {
	addr = addr.Unmap()
	for _, b := range blockPages {
		if addr == b {
			return true
		}
	}
	return false
}

// ErrBlockPage is a test's error when the server's name resolves to the
// block page: the config cannot work on this network's DNS.
const ErrBlockPage = "the server's name resolves to Iran's block page (10.10.34.x)"

// ResolvesToBlockPage looks host up with resolver (nil: the system's) and
// reports whether an answer is a block page address. An IP host, or a
// lookup that fails or times out, is not.
func ResolvesToBlockPage(ctx context.Context, resolver *net.Resolver, host string, timeout time.Duration) bool {
	if host == "" {
		return false
	}
	if a, err := netip.ParseAddr(host); err == nil {
		return IsBlockPage(a)
	}
	if resolver == nil {
		resolver = net.DefaultResolver
	}
	ctx, cancel := context.WithTimeout(ctx, timeout)
	defer cancel()
	addrs, err := resolver.LookupNetIP(ctx, "ip", host)
	if err != nil {
		return false
	}
	for _, a := range addrs {
		if IsBlockPage(a) {
			return true
		}
	}
	return false
}
