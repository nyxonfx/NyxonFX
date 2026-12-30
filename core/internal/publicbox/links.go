package publicbox

import (
	"crypto/sha1"
	"encoding/base64"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"net"
	"net/url"
	"sort"
	"strconv"
	"strings"
)

// Link is one public config: a share link (vless://, vmess://, trojan://,
// ss://, hysteria2:// or hy2://, tuic://) and the sing-box outbound it
// stands for.
type Link struct {
	URI      string
	Protocol string
	Name     string
	Host     string
	Port     int
	// Outbound is the sing-box outbound, without its tag.
	Outbound map[string]any
}

// Key identifies a server whatever its name: the outbound's settings. Two
// links that differ only in their name (#...) or the order of their
// parameters have the same key.
func (l *Link) Key() string {
	b, _ := json.Marshal(l.Outbound) // map keys are sorted
	sum := sha1.Sum(append([]byte(l.Protocol+"|"), b...))
	return hex.EncodeToString(sum[:10])
}

// UDP reports whether the protocol runs over QUIC.
func (l *Link) UDP() bool { return l.Protocol == "hysteria2" || l.Protocol == "tuic" }

var errUnsupported = errors.New("unsupported config")

// ParseList reads every link in text: one per line, or the whole text in
// base64 (a subscription's page). Lines it cannot read are skipped; links
// with the same Key are kept once.
func ParseList(text string) []*Link {
	body := strings.TrimSpace(text)
	if !strings.Contains(body, "://") {
		if d, ok := decodeBase64(body); ok {
			body = d
		}
	}
	var out []*Link
	seen := map[string]bool{}
	for _, line := range strings.Split(body, "\n") {
		l, err := ParseLink(line)
		if err != nil {
			continue
		}
		k := l.Key()
		if seen[k] {
			continue
		}
		seen[k] = true
		out = append(out, l)
	}
	return out
}

// ParseLink reads one share link.
func ParseLink(raw string) (l *Link, err error) {
	defer func() {
		// A malformed link must never take the core down.
		if r := recover(); r != nil {
			l, err = nil, fmt.Errorf("bad link: %v", r)
		}
	}()
	s := strings.TrimSpace(raw)
	i := strings.Index(s, "://")
	if i <= 0 {
		return nil, errUnsupported
	}
	switch strings.ToLower(s[:i]) {
	case "vmess":
		return parseVMess(s)
	case "ss":
		return parseShadowsocks(s)
	case "vless", "trojan", "hysteria2", "hy2", "tuic":
		return parseUserAtHost(s, strings.ToLower(s[:i]))
	case WireGuardScheme:
		return parseWireGuardLink(s)
	case ChainScheme: // NyxonFX Multi-Hop (chain.go)
		return parseChainLink(s)
	}
	return nil, errUnsupported
}

func decodeBase64(s string) (string, bool) {
	t := strings.Map(func(r rune) rune {
		switch r {
		case ' ', '\n', '\r', '\t':
			return -1
		}
		return r
	}, s)
	t = strings.TrimRight(t, "=")
	if t == "" {
		return "", false
	}
	t = strings.NewReplacer("-", "+", "_", "/").Replace(t)
	b, err := base64.RawStdEncoding.DecodeString(t)
	if err != nil {
		return "", false
	}
	return string(b), true
}

func fragmentName(s string) string {
	i := strings.Index(s, "#")
	if i < 0 {
		return ""
	}
	n, err := url.PathUnescape(s[i+1:])
	if err != nil {
		n = s[i+1:]
	}
	return strings.TrimSpace(n)
}

func isIP(h string) bool { return net.ParseIP(h) != nil }

// params is a link's settings by name: vless/trojan query parameters, or
// vmess's JSON fields under the same names.
type params map[string]string

func (p params) get(keys ...string) string {
	for _, k := range keys {
		if v := strings.TrimSpace(p[k]); v != "" {
			return v
		}
	}
	return ""
}

var fingerprints = map[string]bool{
	"chrome": true, "firefox": true, "edge": true, "safari": true, "360": true,
	"qq": true, "ios": true, "android": true, "random": true, "randomized": true,
}

// tlsOptions is the outbound's tls block, or nil when the link has none.
func tlsOptions(p params, server string, force bool) map[string]any {
	security := strings.ToLower(p.get("security"))
	if !force && security != "tls" && security != "reality" && security != "xtls" {
		return nil
	}
	if security == "none" && !force {
		return nil
	}
	t := map[string]any{"enabled": true}
	sni := p.get("sni", "peer", "host")
	if i := strings.Index(sni, ","); i >= 0 {
		sni = sni[:i]
	}
	if sni == "" && !isIP(server) {
		sni = server
	}
	if sni != "" {
		t["server_name"] = sni
	}
	switch p.get("allowInsecure", "insecure", "allow_insecure") {
	case "1", "true":
		t["insecure"] = true
	}
	if alpn := p.get("alpn"); alpn != "" {
		var list []string
		for _, a := range strings.Split(alpn, ",") {
			if a = strings.TrimSpace(a); a != "" {
				list = append(list, a)
			}
		}
		if len(list) > 0 {
			t["alpn"] = list
		}
	}
	fp := strings.ToLower(p.get("fp"))
	if security == "reality" {
		if !fingerprints[fp] {
			fp = "chrome"
		}
		pbk := p.get("pbk")
		if pbk == "" {
			return nil
		}
		t["reality"] = map[string]any{"enabled": true, "public_key": pbk, "short_id": p.get("sid")}
	}
	if fingerprints[fp] {
		t["utls"] = map[string]any{"enabled": true, "fingerprint": fp}
	}
	return t
}

// transportOptions is the v2ray transport; ok is false for one sing-box
// does not have (kcp, xhttp, ...).
func transportOptions(p params) (map[string]any, bool) {
	kind := strings.ToLower(p.get("type", "net"))
	host := p.get("host")
	path := p.get("path")
	switch kind {
	case "", "tcp", "raw":
		if strings.EqualFold(p.get("headerType"), "http") {
			return nil, false
		}
		return nil, true
	case "ws":
		t := map[string]any{"type": "ws"}
		if path == "" {
			path = "/"
		}
		// ?ed=2048 in the path is early data (Xray's way of writing it).
		if u, err := url.Parse(path); err == nil {
			if ed := u.Query().Get("ed"); ed != "" {
				if n, err := strconv.Atoi(ed); err == nil && n > 0 {
					q := u.Query()
					q.Del("ed")
					u.RawQuery = q.Encode()
					path = u.String()
					t["max_early_data"] = n
					t["early_data_header_name"] = "Sec-WebSocket-Protocol"
				}
			}
		}
		t["path"] = path
		if host != "" {
			t["headers"] = map[string]any{"Host": host}
		}
		return t, true
	case "grpc":
		return map[string]any{"type": "grpc", "service_name": p.get("serviceName", "service_name", "path")}, true
	case "http", "h2":
		t := map[string]any{"type": "http"}
		if path != "" {
			t["path"] = path
		}
		if host != "" {
			t["host"] = strings.Split(host, ",")
		}
		return t, true
	case "httpupgrade":
		t := map[string]any{"type": "httpupgrade"}
		if path != "" {
			t["path"] = path
		}
		if host != "" {
			t["host"] = host
		}
		return t, true
	}
	return nil, false
}

func splitHostPort(u *url.URL) (string, int, error) {
	host := u.Hostname()
	port, err := strconv.Atoi(u.Port())
	if host == "" || err != nil || port <= 0 || port > 65535 {
		return "", 0, errors.New("no server address")
	}
	return host, port, nil
}

func parseUserAtHost(s, scheme string) (*Link, error) {
	u, err := url.Parse(s)
	if err != nil {
		return nil, err
	}
	host, port, err := splitHostPort(u)
	if err != nil {
		return nil, err
	}
	p := params{}
	for k, v := range u.Query() {
		if len(v) > 0 {
			p[k] = v[0]
		}
	}
	user := u.User.Username()
	if pw, ok := u.User.Password(); ok {
		user += ":" + pw
	}
	if user == "" {
		return nil, errors.New("no user")
	}
	out := map[string]any{"server": host, "server_port": port}
	var proto string
	switch scheme {
	case "vless":
		proto = "vless"
		out["type"] = "vless"
		out["uuid"] = user
		if flow := p.get("flow"); strings.HasPrefix(flow, "xtls-rprx-vision") {
			out["flow"] = "xtls-rprx-vision"
		}
		if t := tlsOptions(p, host, false); t != nil {
			out["tls"] = t
		} else if p.get("security") == "reality" {
			return nil, errors.New("reality without a public key")
		}
		tr, ok := transportOptions(p)
		if !ok {
			return nil, errUnsupported
		}
		if tr != nil {
			out["transport"] = tr
		}
		if p.get("encryption") != "" && p.get("encryption") != "none" {
			return nil, errUnsupported
		}
	case "trojan":
		proto = "trojan"
		out["type"] = "trojan"
		out["password"] = user
		if !strings.EqualFold(p.get("security"), "none") {
			if t := tlsOptions(p, host, true); t != nil {
				out["tls"] = t
			}
		}
		tr, ok := transportOptions(p)
		if !ok {
			return nil, errUnsupported
		}
		if tr != nil {
			out["transport"] = tr
		}
	case "hysteria2", "hy2":
		proto = "hysteria2"
		out["type"] = "hysteria2"
		out["password"] = user
		if o := p.get("obfs"); o != "" && o != "none" {
			out["obfs"] = map[string]any{"type": o, "password": p.get("obfs-password", "obfs_password")}
		}
		t := tlsOptions(p, host, true)
		delete(t, "utls")
		out["tls"] = t
	case "tuic":
		proto = "tuic"
		out["type"] = "tuic"
		uuid, pw, _ := strings.Cut(user, ":")
		out["uuid"] = uuid
		out["password"] = pw
		if cc := p.get("congestion_control"); cc != "" {
			out["congestion_control"] = cc
		}
		if m := p.get("udp_relay_mode"); m == "native" || m == "quic" {
			out["udp_relay_mode"] = m
		}
		t := tlsOptions(p, host, true)
		delete(t, "utls")
		if _, ok := t["alpn"]; !ok {
			t["alpn"] = []string{"h3"}
		}
		out["tls"] = t
	}
	name := fragmentName(s)
	if name == "" {
		name = proto + " " + host
	}
	return &Link{URI: s, Protocol: proto, Name: name, Host: host, Port: port, Outbound: out}, nil
}

func parseVMess(s string) (*Link, error) {
	body := s[len("vmess://"):]
	if i := strings.Index(body, "#"); i >= 0 {
		body = body[:i]
	}
	text, ok := decodeBase64(body)
	if !ok {
		return nil, errors.New("vmess: not base64")
	}
	var j map[string]any
	if err := json.Unmarshal([]byte(text), &j); err != nil {
		return nil, err
	}
	p := params{}
	for k, v := range j {
		switch x := v.(type) {
		case string:
			p[k] = x
		case float64:
			p[k] = strconv.FormatFloat(x, 'f', -1, 64)
		}
	}
	host := p.get("add")
	port, err := strconv.Atoi(p.get("port"))
	if host == "" || err != nil || port <= 0 || port > 65535 {
		return nil, errors.New("vmess: no server address")
	}
	if p.get("id") == "" {
		return nil, errors.New("vmess: no id")
	}
	// vmess's JSON names its header type "type", which the transport reads
	// as the network: move it aside.
	p["headerType"] = p["type"]
	p["type"] = p.get("net")
	p["security"] = p.get("tls")
	security := p.get("scy")
	switch security {
	case "", "auto", "aes-128-gcm", "chacha20-poly1305", "none", "zero":
	default:
		security = "auto"
	}
	if security == "" {
		security = "auto"
	}
	aid, _ := strconv.Atoi(p.get("aid"))
	out := map[string]any{
		"type": "vmess", "server": host, "server_port": port,
		"uuid": p.get("id"), "security": security, "alter_id": aid,
	}
	if t := tlsOptions(p, host, false); t != nil {
		out["tls"] = t
	}
	tr, ok := transportOptions(p)
	if !ok {
		return nil, errUnsupported
	}
	if tr != nil {
		out["transport"] = tr
	}
	name := p.get("ps")
	if name == "" {
		name = "vmess " + host
	}
	return &Link{URI: s, Protocol: "vmess", Name: name, Host: host, Port: port, Outbound: out}, nil
}

var ssMethods = map[string]string{
	"chacha20-poly1305": "chacha20-ietf-poly1305",
}

func parseShadowsocks(s string) (*Link, error) {
	body := s[len("ss://"):]
	if i := strings.Index(body, "#"); i >= 0 {
		body = body[:i]
	}
	query := ""
	if i := strings.Index(body, "?"); i >= 0 {
		query = body[i+1:]
		body = body[:i]
	}
	body = strings.TrimSuffix(body, "/")
	if !strings.Contains(body, "@") {
		d, ok := decodeBase64(body)
		if !ok {
			return nil, errors.New("ss: not base64")
		}
		body = d
	}
	at := strings.LastIndex(body, "@")
	if at < 0 {
		return nil, errors.New("ss: no server")
	}
	user, address := body[:at], strings.TrimSuffix(body[at+1:], "/")
	if d, ok := decodeBase64(user); ok && strings.Contains(d, ":") {
		user = d
	} else if d, err := url.PathUnescape(user); err == nil {
		user = d
	}
	method, password, ok := strings.Cut(user, ":")
	if !ok || method == "" {
		return nil, errors.New("ss: no method")
	}
	method = strings.ToLower(method)
	if m, ok := ssMethods[method]; ok {
		method = m
	}
	host, portText, err := net.SplitHostPort(address)
	if err != nil {
		return nil, err
	}
	port, err := strconv.Atoi(portText)
	if host == "" || err != nil || port <= 0 || port > 65535 {
		return nil, errors.New("ss: no server address")
	}
	out := map[string]any{
		"type": "shadowsocks", "server": host, "server_port": port,
		"method": method, "password": password,
	}
	if query != "" {
		q, _ := url.ParseQuery(query)
		if plugin := q.Get("plugin"); plugin != "" {
			name, opts, _ := strings.Cut(plugin, ";")
			switch name {
			case "obfs-local", "simple-obfs":
				out["plugin"] = "obfs-local"
			case "v2ray-plugin":
				out["plugin"] = "v2ray-plugin"
			default:
				return nil, errUnsupported
			}
			if opts != "" {
				out["plugin_opts"] = opts
			}
		}
	}
	name := fragmentName(s)
	if name == "" {
		name = "shadowsocks " + host
	}
	return &Link{URI: s, Protocol: "shadowsocks", Name: name, Host: host, Port: port, Outbound: out}, nil
}

// FlagCountry reads a country flag (two regional indicator letters) in a
// config's name: the country its publisher says it is in, or "".
func FlagCountry(name string) string {
	rs := []rune(name)
	for i := 0; i+1 < len(rs); i++ {
		a, b := rs[i], rs[i+1]
		if a >= 0x1F1E6 && a <= 0x1F1FF && b >= 0x1F1E6 && b <= 0x1F1FF {
			return string([]rune{'A' + (a - 0x1F1E6), 'A' + (b - 0x1F1E6)})
		}
	}
	return ""
}

// Flag is the emoji flag of a two-letter country code.
func Flag(code string) string {
	if len(code) != 2 {
		return ""
	}
	c := strings.ToUpper(code)
	if c[0] < 'A' || c[0] > 'Z' || c[1] < 'A' || c[1] > 'Z' {
		return ""
	}
	return string([]rune{0x1F1E6 + rune(c[0]-'A'), 0x1F1E6 + rune(c[1]-'A')})
}

// sortedKeys is for stable output in tests and logs.
func sortedKeys(m map[string][]Entry) []string {
	keys := make([]string, 0, len(m))
	for k := range m {
		keys = append(keys, k)
	}
	sort.Strings(keys)
	return keys
}
