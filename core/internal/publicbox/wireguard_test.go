package publicbox

import (
	"context"
	"encoding/json"
	"strings"
	"testing"

	"github.com/sagernet/sing-box/option"
	singjson "github.com/sagernet/sing/common/json"
)

// A Proton-style .conf (keys are random test values).
const sampleWireGuardConf = `[Interface]
# Key for test
# Bouncing = 3
PrivateKey = 02RGHnNNOmp1eN399KGrNESXP6rCyIf7vSJbAgl2EkM=
Address = 10.2.0.2/32, fd00::2
DNS = 10.2.0.1
MTU = 1420

[Peer]
# NL-FREE#1
PublicKey = ycFfsq+eWdYbYY9WRmWI/d9ZLd55EY8EAl8jJHhov9M=
AllowedIPs = 0.0.0.0/0, ::/0
Endpoint = 127.0.0.1:51820
PersistentKeepalive = 25
`

func TestWireGuardConfToSingBox(t *testing.T) {
	l, err := WireGuardLink(sampleWireGuardConf, "NL-FREE#1")
	if err != nil {
		t.Fatal(err)
	}
	if l.Protocol != "wireguard" || l.Host != "127.0.0.1" || l.Port != 51820 || !strings.HasPrefix(l.URI, "wg://") {
		t.Fatalf("%+v", l)
	}
	// The link reads back to the same config and name.
	back, err := ParseLink(l.URI)
	if err != nil || back.Key() != l.Key() || back.Name != "NL-FREE#1" {
		t.Fatalf("round trip: %v %+v", err, back)
	}
	ob := l.Outbound
	if ob["address"].([]string)[1] != "fd00::2/128" || ob["mtu"] != 1420 {
		t.Fatalf("%v", ob)
	}
	// The whole configuration reads as sing-box options, with the endpoint
	// in endpoints and the inbound routed to it.
	o := buildOptions(ob, &inboundSpec{port: 1080, user: "u", password: "p"}, "1.1.1.1")
	if len(o["endpoints"].([]any)) != 1 || len(o["outbounds"].([]any)) != 0 {
		t.Fatalf("%v", o)
	}
	if !WireGuardSupported {
		t.Skip("reading the endpoint needs the with_gvisor tag")
	}
	raw, _ := json.Marshal(o)
	var opts option.Options
	if err := singjson.UnmarshalContext(boxContext(context.Background()), raw, &opts); err != nil {
		t.Fatalf("sing-box options: %v\n%s", err, raw)
	}
	if len(opts.Endpoints) != 1 || opts.Endpoints[0].Type != "wireguard" {
		t.Fatalf("endpoints %+v", opts.Endpoints)
	}
	wg, ok := opts.Endpoints[0].Options.(*option.WireGuardEndpointOptions)
	if !ok || len(wg.Peers) != 1 || wg.Peers[0].Port != 51820 || wg.Peers[0].PersistentKeepaliveInterval != 25 {
		t.Fatalf("wireguard options %+v", opts.Endpoints[0].Options)
	}
}

func TestWireGuardStarts(t *testing.T) {
	if !WireGuardSupported {
		t.Skip("WireGuard needs the with_gvisor tag")
	}
	l, err := WireGuardLink(sampleWireGuardConf, "")
	if err != nil {
		t.Fatal(err)
	}
	// sing-box starts the endpoint (no handshake needed to start).
	inst, err := startInstance(l.Outbound, nil, "1.1.1.1")
	if err != nil {
		t.Fatal(err)
	}
	inst.close()
}

func TestWireGuardBadConf(t *testing.T) {
	for _, c := range []string{"", "[Interface]\nPrivateKey = x\n", "[Interface]\nPrivateKey = x\nAddress = 10.0.0.2/32\n[Peer]\nPublicKey = y\n", "[Interface]\nPrivateKey = x\nAddress = nope\n"} {
		if _, err := WireGuardLink(c, ""); err == nil {
			t.Fatalf("accepted %q", c)
		}
	}
}
