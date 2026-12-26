package publicbox

import (
	"context"

	box "github.com/sagernet/sing-box"
	"github.com/sagernet/sing-box/adapter/certificate"
	"github.com/sagernet/sing-box/adapter/endpoint"
	"github.com/sagernet/sing-box/adapter/inbound"
	"github.com/sagernet/sing-box/adapter/outbound"
	"github.com/sagernet/sing-box/adapter/service"
	"github.com/sagernet/sing-box/dns"
	"github.com/sagernet/sing-box/dns/transport"
	"github.com/sagernet/sing-box/protocol/block"
	"github.com/sagernet/sing-box/protocol/direct"
	"github.com/sagernet/sing-box/protocol/mixed"
	"github.com/sagernet/sing-box/protocol/shadowsocks"
	"github.com/sagernet/sing-box/protocol/trojan"
	"github.com/sagernet/sing-box/protocol/vless"
	"github.com/sagernet/sing-box/protocol/vmess"
)

// boxContext carries only the protocols public configs use, instead of
// sing-box's include package (every protocol, and their size): the mixed
// inbound; direct, block, VLESS, VMess, Trojan and Shadowsocks outbounds;
// Hysteria2 and TUIC with the with_quic build tag (registry_quic.go);
// Reality and uTLS come with the with_utls tag inside sing-box itself.
func boxContext(ctx context.Context) context.Context {
	in := inbound.NewRegistry()
	mixed.RegisterInbound(in)

	out := outbound.NewRegistry()
	direct.RegisterOutbound(out)
	block.RegisterOutbound(out)
	vless.RegisterOutbound(out)
	vmess.RegisterOutbound(out)
	trojan.RegisterOutbound(out)
	shadowsocks.RegisterOutbound(out)
	registerQUICOutbounds(out)

	dnsTransports := dns.NewTransportRegistry()
	transport.RegisterUDP(dnsTransports)
	transport.RegisterTCP(dnsTransports)

	endpoints := endpoint.NewRegistry()
	registerEndpoints(endpoints) // WireGuard with the with_gvisor tag

	return box.Context(ctx, in, out, endpoints, dnsTransports,
		service.NewRegistry(), certificate.NewRegistry())
}
