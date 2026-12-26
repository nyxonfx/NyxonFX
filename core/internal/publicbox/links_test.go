package publicbox

import (
	"encoding/base64"
	"strings"
	"testing"
)

func TestParseVLESSReality(t *testing.T) {
	l, err := ParseLink("vless://11111111-2222-3333-4444-555555555555@example.com:443?security=reality&sni=www.speedtest.net&pbk=abcDEF&sid=6ba8&fp=chrome&type=tcp&flow=xtls-rprx-vision#%F0%9F%87%A9%F0%9F%87%AA%20Germany")
	if err != nil {
		t.Fatal(err)
	}
	if l.Protocol != "vless" || l.Host != "example.com" || l.Port != 443 {
		t.Fatalf("got %+v", l)
	}
	tls := l.Outbound["tls"].(map[string]any)
	if tls["server_name"] != "www.speedtest.net" {
		t.Fatalf("sni %v", tls["server_name"])
	}
	if r := tls["reality"].(map[string]any); r["public_key"] != "abcDEF" || r["short_id"] != "6ba8" {
		t.Fatalf("reality %v", r)
	}
	if l.Outbound["flow"] != "xtls-rprx-vision" {
		t.Fatal("flow")
	}
	if FlagCountry(l.Name) != "DE" {
		t.Fatalf("flag country %q", FlagCountry(l.Name))
	}
}

func TestParseVLESSWebSocketEarlyData(t *testing.T) {
	l, err := ParseLink("vless://uuid@1.2.3.4:8443?type=ws&security=tls&host=cdn.example.org&path=%2Fws%3Fed%3D2048#x")
	if err != nil {
		t.Fatal(err)
	}
	tr := l.Outbound["transport"].(map[string]any)
	if tr["path"] != "/ws" || tr["max_early_data"] != 2048 {
		t.Fatalf("transport %v", tr)
	}
	if tls := l.Outbound["tls"].(map[string]any); tls["server_name"] != "cdn.example.org" {
		t.Fatalf("sni from host %v", tls)
	}
}

func TestParseVMess(t *testing.T) {
	j := `{"v":"2","ps":"🇺🇸 US","add":"v.example.com","port":"443","id":"abcd","aid":"0","scy":"auto","net":"ws","type":"none","host":"h.example.com","path":"/p","tls":"tls","sni":""}`
	l, err := ParseLink("vmess://" + base64.StdEncoding.EncodeToString([]byte(j)))
	if err != nil {
		t.Fatal(err)
	}
	if l.Protocol != "vmess" || l.Port != 443 || l.Outbound["uuid"] != "abcd" {
		t.Fatalf("got %+v", l.Outbound)
	}
	if l.Outbound["transport"].(map[string]any)["type"] != "ws" {
		t.Fatal("ws")
	}
	if l.Outbound["tls"] == nil {
		t.Fatal("tls")
	}
}

func TestParseTrojanAndShadowsocks(t *testing.T) {
	l, err := ParseLink("trojan://secret@t.example.com:443?sni=s.example.com#T")
	if err != nil || l.Outbound["password"] != "secret" || l.Outbound["tls"] == nil {
		t.Fatalf("trojan %v %v", l, err)
	}
	ss := "ss://" + base64.RawURLEncoding.EncodeToString([]byte("aes-256-gcm:pw")) + "@1.2.3.4:8388#S"
	l, err = ParseLink(ss)
	if err != nil || l.Outbound["method"] != "aes-256-gcm" || l.Outbound["password"] != "pw" || l.Port != 8388 {
		t.Fatalf("ss %v %v", l, err)
	}
	legacy := "ss://" + base64.StdEncoding.EncodeToString([]byte("chacha20-poly1305:pw@5.6.7.8:443"))
	l, err = ParseLink(legacy)
	if err != nil || l.Outbound["method"] != "chacha20-ietf-poly1305" || l.Host != "5.6.7.8" {
		t.Fatalf("legacy ss %v %v", l, err)
	}
}

func TestParseQUIC(t *testing.T) {
	l, err := ParseLink("hy2://pass@h.example.com:443?sni=a.example.com&obfs=salamander&obfs-password=o&insecure=1#H")
	if err != nil || l.Protocol != "hysteria2" || !l.UDP() {
		t.Fatalf("hy2 %v %v", l, err)
	}
	if l.Outbound["obfs"].(map[string]any)["password"] != "o" {
		t.Fatal("obfs")
	}
	l, err = ParseLink("tuic://uuid:pw@t.example.com:443?congestion_control=bbr&alpn=h3#T")
	if err != nil || l.Outbound["uuid"] != "uuid" || l.Outbound["password"] != "pw" {
		t.Fatalf("tuic %v %v", l, err)
	}
}

func TestParseRejects(t *testing.T) {
	for _, s := range []string{
		"", "http://x", "vless://@h:1", "vless://u@h", "vless://u@h:443?type=kcp",
		"vless://u@h:443?security=reality", "vmess://notbase64!!", "ss://bad", "trojan://p@h:99999",
	} {
		if l, err := ParseLink(s); err == nil {
			t.Errorf("%q parsed: %+v", s, l)
		}
	}
}

func TestParseListDedupes(t *testing.T) {
	text := strings.Join([]string{
		"trojan://p@h.example.com:443#one",
		"trojan://p@h.example.com:443#two",
		"garbage",
		"vless://u@h.example.com:443?security=tls#three",
	}, "\n")
	if n := len(ParseList(text)); n != 2 {
		t.Fatalf("plain: %d", n)
	}
	if n := len(ParseList(base64.StdEncoding.EncodeToString([]byte(text)))); n != 2 {
		t.Fatalf("base64: %d", n)
	}
}

func TestFlagAndTrace(t *testing.T) {
	if Flag("nl") != "🇳🇱" || FlagCountry("🇳🇱 x") != "NL" || FlagCountry("none") != "" {
		t.Fatal("flags")
	}
	if c := parseTrace(strings.NewReader("fl=1\nip=1.2.3.4\nloc=FI\ntls=TLSv1.3\n")); c != "FI" {
		t.Fatalf("trace %q", c)
	}
}

func TestMirrorsOf(t *testing.T) {
	got := mirrorsOf("https://raw.githubusercontent.com/a/b/main/x/y.txt")
	if len(got) == 0 || got[0] != "https://cdn.jsdelivr.net/gh/a/b@main/x/y.txt" {
		t.Fatal(got)
	}
	if mirrorsOf("https://example.com/sub.txt") != nil {
		t.Fatal("a non-GitHub source has no mirrors")
	}
	for _, s := range DefaultSources {
		m := mirrorsOf(s.URL)
		if len(m) != len(s.Mirrors) || len(m) < 4 {
			t.Fatalf("%s: %v", s.URL, s.Mirrors)
		}
		for i := range m {
			if m[i] != s.Mirrors[i] {
				t.Fatalf("%s: %s", s.URL, s.Mirrors[i])
			}
		}
	}
}

func TestSettingsNormalized(t *testing.T) {
	s := Settings{MaxDelayMS: 1, Country: "x"}.normalized()
	if s.MaxDelayMS != 200 || s.CheckIntervalSec != 15 || s.Country != "" || s.PerCountry != 8 {
		t.Fatalf("%+v", s)
	}
}

func TestPoolBest(t *testing.T) {
	p := PoolData{Countries: map[string][]Entry{
		"DE": {{URI: "a", DelayMS: 300}, {URI: "b", DelayMS: 100}},
		"NL": {{URI: "c", DelayMS: 50}},
	}}
	b := p.Best("DE")
	if b[0].URI != "b" || b[1].URI != "a" || b[2].URI != "c" {
		t.Fatalf("%v", b)
	}
	if p.Best("")[0].URI != "c" || p.Count() != 3 {
		t.Fatal("best overall")
	}
}

func TestBetterDoesNotFlap(t *testing.T) {
	cases := []struct {
		ms, last int
		want     bool
	}{
		{150, 260, true},  // within the limit
		{240, 260, false}, // over it and barely faster: stay
		{180, -1, true},   // the current one died
		{500, -1, true},   // dead: anything within three times the limit
		{700, -1, false},
		{300, 450, true}, // a quarter faster
		{-1, 300, false},
	}
	for _, c := range cases {
		if got := better(c.ms, c.last, 200); got != c.want {
			t.Fatalf("better(%d, %d) = %v", c.ms, c.last, got)
		}
	}
}

func TestMergePools(t *testing.T) {
	old := PoolData{Countries: map[string][]Entry{
		"DE": {{URI: "a", DelayMS: 300}, {URI: "b", DelayMS: 100}},
	}}
	fresh := PoolData{Countries: map[string][]Entry{
		"DE": {{URI: "a", DelayMS: 50}},
		"NL": {{URI: "c", DelayMS: 80}},
	}}
	m := mergePools(old, fresh, 8)
	if m.Count() != 3 || m.Countries["DE"][0].URI != "a" || m.Countries["DE"][0].DelayMS != 50 {
		t.Fatalf("%+v", m)
	}
	if n := mergePools(old, fresh, 1).Count(); n != 2 {
		t.Fatalf("per country: %d", n)
	}
}
