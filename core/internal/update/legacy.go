package update

// Up to 1.0.26 the program had an earlier name (oldAppName), and so did
// its files and folders (legacyApp, legacyCore, the macOS bundle). The update of those versions checks that
// a new version's package holds the app and its core under these names,
// and starts the app by its name once the files are swapped; so each
// package also carries an entry under the old names (legacyApp and
// legacyCore of each system: on Windows a copy of the app and an empty
// file, on Linux and macOS links), which Migrate removes again where it
// can. The packages may stop carrying them once no version before 1.0.27 is
// in use.

// legacyVersionPrefix is the version comment of the checksum list under the
// name before 1.0.27. The core of those versions takes a fixed-name package
// only with it, so the release job signs it beside versionPrefix's
// (.github/workflows/build.yml) until no such version is in use.
const legacyVersionPrefix = "# Arman VPN version: "

// The app's name since 1.0.27, and the one before.
const (
	appName    = "NyxonFX"
	oldAppName = "Arman VPN"
)

// relocate gives the app in appDir its new name after an update installed
// it, and returns where it is then; on macOS the bundle of a version before
// 1.0.27 becomes NyxonFX.app (legacy_darwin.go), elsewhere the folder
// stays (one the user chose, or Setup's).
var relocate = func(appDir string) string { return appDir }
