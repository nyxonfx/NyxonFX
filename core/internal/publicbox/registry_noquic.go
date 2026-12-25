//go:build !with_quic

package publicbox

import "github.com/sagernet/sing-box/adapter/outbound"

// QUICSupported reports whether Hysteria2 and TUIC are in this build.
const QUICSupported = false

func registerQUICOutbounds(*outbound.Registry) {}
