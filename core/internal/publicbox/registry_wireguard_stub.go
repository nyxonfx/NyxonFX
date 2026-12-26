//go:build !with_gvisor

package publicbox

import "github.com/sagernet/sing-box/adapter/endpoint"

// WireGuardSupported reports whether WireGuard configs run in this build:
// they need the with_gvisor tag (sing-box's userspace network stack).
const WireGuardSupported = false

func registerEndpoints(*endpoint.Registry) {}
