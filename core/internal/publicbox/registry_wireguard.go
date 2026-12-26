//go:build with_gvisor

package publicbox

import (
	"github.com/sagernet/sing-box/adapter/endpoint"
	"github.com/sagernet/sing-box/protocol/wireguard"
)

// WireGuardSupported reports whether WireGuard configs run in this build.
const WireGuardSupported = true

func registerEndpoints(registry *endpoint.Registry) { wireguard.RegisterEndpoint(registry) }
