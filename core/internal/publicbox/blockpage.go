package publicbox

// NyxonFX: fail fast on Iran's block page. A filtered name resolves to
// 10.10.34.34-36 on Iranian DNS; a config whose server name does can never
// connect on this network, so its tests end at once instead of waiting
// for the timeout.

import (
	"context"
	"errors"
	"net"
	"net/netip"
	"strconv"
	"time"

	"github.com/armanlife/arman-vpn-client/core/internal/saver"
)

// errBlockPage is a test's error for a name that resolves to the block page.
var errBlockPage = errors.New(saver.ErrBlockPage)

// blockLookupTimeout bounds the extra lookup a full test makes.
const blockLookupTimeout = 3 * time.Second

// resolveChecked resolves host with dns (an IP host is itself), and fails
// with errBlockPage when an answer is a block page address.
func resolveChecked(ctx context.Context, host, dns string, timeout time.Duration) ([]netip.Addr, error) {
	if a, err := netip.ParseAddr(host); err == nil {
		if saver.IsBlockPage(a) {
			return nil, errBlockPage
		}
		return []netip.Addr{a}, nil
	}
	ctx, cancel := context.WithTimeout(ctx, timeout)
	defer cancel()
	addrs, err := Resolver(dns).LookupNetIP(ctx, "ip", host)
	if err != nil {
		return nil, err
	}
	for _, a := range addrs {
		if saver.IsBlockPage(a) {
			return nil, errBlockPage
		}
	}
	if len(addrs) == 0 {
		return nil, errors.New("no address")
	}
	return addrs, nil
}

// blockedName reports whether link's server name resolves to the block
// page (a failed lookup is not: the test itself then decides).
func blockedName(ctx context.Context, l *Link, dns string, timeout time.Duration) bool {
	if l == nil || l.Host == "" {
		return false
	}
	if timeout > blockLookupTimeout {
		timeout = blockLookupTimeout
	}
	_, err := resolveChecked(ctx, l.Host, dns, timeout)
	return errors.Is(err, errBlockPage)
}

// dialChecked connects to host:port over TCP within timeout, through the
// addresses resolveChecked answers, IPv4 first.
func dialChecked(ctx context.Context, host string, port int, dns string, timeout time.Duration) (net.Conn, error) {
	ctx, cancel := context.WithTimeout(ctx, timeout)
	defer cancel()
	addrs, err := resolveChecked(ctx, host, dns, timeout)
	if err != nil {
		return nil, err
	}
	var v4, v6 []netip.Addr
	for _, a := range addrs {
		if a.Unmap().Is4() {
			v4 = append(v4, a.Unmap())
		} else {
			v6 = append(v6, a)
		}
	}
	var d net.Dialer
	var lastErr error
	for _, a := range append(v4, v6...) {
		c, err := d.DialContext(ctx, "tcp", net.JoinHostPort(a.String(), strconv.Itoa(port)))
		if err == nil {
			return c, nil
		}
		lastErr = err
		if ctx.Err() != nil {
			break
		}
	}
	return nil, lastErr
}
