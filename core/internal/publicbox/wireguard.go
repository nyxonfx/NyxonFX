package publicbox

// NyxonFX: WireGuard configs (a standard .conf: Proton VPN free,
// Windscribe's config generator, WARP) through sing-box's WireGuard
// endpoint, on its userspace network stack. The engine keeps a .conf as a
// link of its own, wg://<base64url of the .conf>#name, so it is stored,
// tested and started like any other public config. In a build without the
// with_gvisor tag (registry_wireguard_stub.go) such a config fails to start
// with a clear error.

import (
	"encoding/base64"
	"errors"
	"fmt"
	"net"
	"net/netip"
	"net/url"
	"strconv"
	"strings"
)

// WireGuardScheme is the links' scheme for WireGuard configs.
const WireGuardScheme = "wg"

// maxWireGuardConf bounds a .conf's size.
const maxWireGuardConf = 16 << 10

// WireGuardLink makes the wg:// link of a .conf, named name (the .conf's
// file name, say; empty: its server).
func WireGuardLink(conf, name string) (*Link, error) {
	if len(conf) > maxWireGuardConf {
		return nil, errors.New("wireguard: the file is too large")
	}
	ob, host, port, err := wireGuardEndpoint(conf)
	if err != nil {
		return nil, err
	}
	name = strings.TrimSpace(name)
	if name == "" {
		name = host
	}
	uri := WireGuardScheme + "://" + base64.RawURLEncoding.EncodeToString([]byte(conf)) + "#" + url.PathEscape(name)
	return &Link{URI: uri, Protocol: "wireguard", Name: name, Host: host, Port: port, Outbound: ob}, nil
}

// parseWireGuardLink reads a wg:// link.
func parseWireGuardLink(s string) (*Link, error) {
	body := s[len(WireGuardScheme)+3:]
	name := ""
	if i := strings.IndexByte(body, '#'); i >= 0 {
		name, _ = url.PathUnescape(body[i+1:])
		body = body[:i]
	}
	conf, err := base64.RawURLEncoding.DecodeString(strings.TrimRight(body, "="))
	if err != nil {
		return nil, fmt.Errorf("wireguard: %w", err)
	}
	return WireGuardLink(string(conf), name)
}

// wireGuardEndpoint reads a .conf into a sing-box WireGuard endpoint
// (without its tag), and answers its peer's host and port.
func wireGuardEndpoint(conf string) (map[string]any, string, int, error) {
	var (
		section    string
		privateKey string
		addresses  []string
		mtu        int
		peers      []map[string]any
		peer       map[string]any
		firstHost  string
		firstPort  int
	)
	for _, raw := range strings.Split(strings.ReplaceAll(conf, "\r", ""), "\n") {
		line := strings.TrimSpace(raw)
		if i := strings.IndexAny(line, "#;"); i >= 0 {
			line = strings.TrimSpace(line[:i])
		}
		if line == "" {
			continue
		}
		if strings.HasPrefix(line, "[") && strings.HasSuffix(line, "]") {
			section = strings.ToLower(strings.Trim(line, "[] "))
			if section == "peer" {
				peer = map[string]any{}
				peers = append(peers, peer)
			}
			continue
		}
		k, v, ok := strings.Cut(line, "=")
		if !ok {
			continue
		}
		k, v = strings.ToLower(strings.TrimSpace(k)), strings.TrimSpace(v)
		switch section {
		case "interface":
			switch k {
			case "privatekey":
				privateKey = v
			case "address":
				for _, a := range strings.Split(v, ",") {
					a = strings.TrimSpace(a)
					if a == "" {
						continue
					}
					if !strings.Contains(a, "/") {
						if ip, err := netip.ParseAddr(a); err == nil {
							a = netip.PrefixFrom(ip, ip.BitLen()).String()
						}
					}
					if _, err := netip.ParsePrefix(a); err != nil {
						return nil, "", 0, fmt.Errorf("wireguard: bad Address %q", a)
					}
					addresses = append(addresses, a)
				}
			case "mtu":
				mtu, _ = strconv.Atoi(v)
			}
		case "peer":
			switch k {
			case "publickey":
				peer["public_key"] = v
			case "presharedkey":
				peer["pre_shared_key"] = v
			case "allowedips":
				var ips []string
				for _, a := range strings.Split(v, ",") {
					if a = strings.TrimSpace(a); a != "" {
						if _, err := netip.ParsePrefix(a); err != nil {
							return nil, "", 0, fmt.Errorf("wireguard: bad AllowedIPs %q", a)
						}
						ips = append(ips, a)
					}
				}
				peer["allowed_ips"] = ips
			case "endpoint":
				host, portText, err := net.SplitHostPort(v)
				if err != nil {
					return nil, "", 0, fmt.Errorf("wireguard: bad Endpoint %q", v)
				}
				port, err := strconv.Atoi(portText)
				if err != nil || port <= 0 || port > 65535 {
					return nil, "", 0, fmt.Errorf("wireguard: bad Endpoint port %q", v)
				}
				peer["address"], peer["port"] = host, port
				if firstHost == "" {
					firstHost, firstPort = host, port
				}
			case "persistentkeepalive":
				if n, err := strconv.Atoi(v); err == nil && n > 0 && n < 65536 {
					peer["persistent_keepalive_interval"] = n
				}
			}
		}
	}
	if privateKey == "" {
		return nil, "", 0, errors.New("wireguard: no PrivateKey in [Interface]")
	}
	if len(addresses) == 0 {
		return nil, "", 0, errors.New("wireguard: no Address in [Interface]")
	}
	if len(peers) == 0 {
		return nil, "", 0, errors.New("wireguard: no [Peer]")
	}
	list := make([]any, 0, len(peers))
	for _, p := range peers {
		if p["public_key"] == nil || p["address"] == nil {
			return nil, "", 0, errors.New("wireguard: a [Peer] needs PublicKey and Endpoint")
		}
		if p["allowed_ips"] == nil {
			p["allowed_ips"] = []string{"0.0.0.0/0", "::/0"}
		}
		list = append(list, p)
	}
	ob := map[string]any{
		"type":        "wireguard",
		"address":     addresses,
		"private_key": privateKey,
		"peers":       list,
	}
	if mtu >= 1280 && mtu <= 1500 {
		ob["mtu"] = mtu
	}
	return ob, firstHost, firstPort, nil
}

// isEndpoint reports whether a sing-box "outbound" is really an endpoint
// (WireGuard), which goes in the configuration's endpoints.
func isEndpoint(ob map[string]any) bool { t, _ := ob["type"].(string); return t == "wireguard" }
