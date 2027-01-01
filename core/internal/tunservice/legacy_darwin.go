package tunservice

import (
	"errors"
	"os"
	"path/filepath"

	"github.com/nyxonfx/NyxonFX/core/internal/logx"
)

// The service of the versions before 1.0.27, under the program's earlier
// name: its launchd job and its folder. Installing or removing the new
// service (another label) unloads the old job and removes its file and
// folder.
const (
	legacyLabel  = "com.arman.firefoxvpn.tun"
	legacyFolder = "/Library/Application Support/Arman VPN TUN"
)

// removeLegacy stops and removes the old service and its folder, if they
// are there; a failure is logged, not returned.
func removeLegacy() {
	file := "/Library/LaunchDaemons/" + legacyLabel + ".plist"
	if _, err := os.Stat(file); err == nil {
		_ = run("launchctl", "bootout", "system/"+legacyLabel)
		if err := os.Remove(file); err != nil && !errors.Is(err, os.ErrNotExist) {
			logx.Warn("TUN service: removing the old service failed err=%s", logx.Err(err))
		}
	}
	if _, err := os.Stat(filepath.Join(legacyFolder, "arman-vpn-tun")); err == nil {
		if err := os.RemoveAll(legacyFolder); err != nil {
			logx.Warn("TUN service: removing the old service's folder failed err=%s", logx.Err(err))
		}
	}
}
