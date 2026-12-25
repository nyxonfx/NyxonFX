//go:build with_quic

package publicbox

import (
	"github.com/sagernet/sing-box/adapter/outbound"
	"github.com/sagernet/sing-box/protocol/hysteria2"
	"github.com/sagernet/sing-box/protocol/tuic"
)

// QUICSupported reports whether Hysteria2 and TUIC are in this build.
const QUICSupported = true

func registerQUICOutbounds(registry *outbound.Registry) {
	hysteria2.RegisterOutbound(registry)
	tuic.RegisterOutbound(registry)
}
