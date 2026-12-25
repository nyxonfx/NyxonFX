# NyxonFX developer notes

NyxonFX is an unofficial fork of [Arman VPN](https://github.com/armanlife/arman-vpn-client)
(GPL-3.0). The Go core (`core/`), the Android VPN service and the Firefox
(Mozilla VPN) engine are upstream's; NyxonFX adds its own Android UI in
`app/lib/nyx/` and a few native calls in
`app/android/app/src/main/kotlin/com/arman/firefoxvpn/NyxBridge.kt`
(channel `nyx/android`). Desktop builds keep the upstream layout.

## Layout

| Path | What |
| --- | --- |
| `app/lib/nyx/nyx_shell.dart` | Splash, first run, the four tabs (Home, Configs, Themes, Settings) |
| `app/lib/nyx/nyx_theme.dart`, `nyx_look.dart`, `nyx_widgets.dart` | Neon presets, the saved look, glass cards, power button, rings |
| `app/lib/nyx/firefox_home.dart` | Firefox 50GB: upstream's engine, quota ring, accounts, in-app sign-up / sign-in |
| `app/lib/nyx/public_configs*.dart` | Subscription + vless/vmess/trojan/ss/hysteria2/tuic parsing, storage, TCP ping, sing-box outbound mapping |
| `app/lib/nyx/public_tunnel.dart` | The public configs engine's Dart side (channel `nyx/tunnel`) |
| `app/lib/nyx/providers.dart`, `tunnel_profiles.dart` | Free VPN sources: Proton VPN, WireGuard, OpenVPN, Lantern |
| `app/lib/nyx/config_badges.dart` | VIP (fastest config, GitHub-star unlock) and Gemini badges |
| `app/lib/nyx/onboarding.dart`, `edge_panel.dart` | Rules, permissions, Samsung Edge panel guide |
| `app/tool/nyx/nyx_icons.py` | Makes every launcher icon from `mark_source.png` |

## Public configs: the sing-box engine

Public configs (VLESS, VMess, Trojan, Shadowsocks, Hysteria2, TUIC) connect
on Android through sing-box, built into the Go core.

| Path | What |
| --- | --- |
| `core/internal/publicbox/` | The engine: sing-box runner, share-link parser, tests, pool, auto switch, settings |
| `core/mobile/public.go` | Its gomobile API (`Public*`) |
| `app/android/.../PublicVpnService.kt` | The VPN for public configs; channel `nyx/tunnel` |
| `app/lib/nyx/public_tunnel.dart` | The Dart side: `PublicTunnel` (calls), `PublicEngine` (status polling) |
| `app/lib/nyx/public_configs_ui.dart` | Home: connect, fastest server, servers by country; Settings group |

**How it runs.** sing-box (`github.com/sagernet/sing-box` v1.14.11) runs a
`mixed` inbound on `127.0.0.1:<random port>` with a random user and
password, and the chosen config as its only outbound. `PublicVpnService`
sets up the VPN (the app itself left out, so sing-box's own connections go
straight out) and runs hev-socks5-tunnel on it, pointed at that inbound;
DNS sent to the VPN is answered by hev with mapped addresses, so sing-box
gets names and the server resolves them. Switching configs restarts only
sing-box, on the same port, so the VPN and the tunnel never restart. The
server names in configs are resolved with the phone's DNS (passed from
Kotlin, followed on network changes) or else 1.1.1.1 / 8.8.8.8, whichever
answers first. Only one VPN runs: starting public configs turns Firefox
50GB off and the other way round (`CoreService.turnOn`); hev is shared, and
`Tun2Socks` remembers which service started it so neither stops the
other's tunnel.

Only the protocols needed are registered (`registry*.go`), instead of
sing-box's `include` package: the mixed inbound; direct, block, VLESS,
VMess, Trojan and Shadowsocks outbounds; Hysteria2 and TUIC with the
`with_quic` build tag; Reality and uTLS come with `with_utls`. The Android
build (`.github/workflows/build.yml`) binds with `-tags "with_quic
with_utls"`. Without the tags (desktop, `go build ./...`) the package still
builds and simply lacks those protocols.

**Tests.** A delay test is a HEAD request to the test URL (default
`https://www.gstatic.com/generate_204`) through the config: through the
running sing-box, or through a short-lived one of its own (standalone and
batch tests, a few at a time). The exit country comes from
`https://www.cloudflare.com/cdn-cgi/trace` (`loc=`) through the config, and
from a flag in the config's name when that fails. On Android a config's
ping in the lists is this real test (TCP connect elsewhere).

**The pool** (`nyx-public-pool.json` in the app's data folder): the engine
fetches public subscriptions (mahdibland/V2RayAggregator `sub/sub_merge.txt`
and `Eternity.txt`; MatinGhanbari/v2ray-configs `all_sub.txt` and
`super-sub.txt`; ALIILAPRO/v2rayNG-Config `sub.txt`; Pawdroid/Free-servers
`sub`; roosterkid/openproxylist `V2RAY_BASE64.txt`; barry-far/V2ray-Config
`Sub1.txt`), from raw.githubusercontent.com, then their jsDelivr mirror,
then through the running config. It reads and dedupes the links (about
11,000 unique in December 2026), checks a random sample for a TCP answer,
tests the quickest `max_test` (200) fully with the country, and keeps the
best 5 per country. It is fetched again every 45 minutes while connected;
a refresh that finds nothing keeps the old pool.

**Auto switch.** Every 30 s the running config is tested. Over 330 ms twice
in a row, or 3 failures, and at least 90 s after the last switch, it moves
to the pool's best config that answers a test, the same country first.

**Settings** (`nyx-public-settings.json`, Settings › Public configs engine):
`auto_switch`, `check_interval_sec`, `max_delay_ms`, `slow_checks`,
`fail_checks`, `cooldown_sec`, `refresh_min`, `test_url`, `test_timeout_ms`,
`concurrency`, `max_test`, `per_country`, `country` (preferred), `sources`
(empty for the list above).

The app says plainly that public servers are run by unknown third parties.

Live check of the sources from a computer:

```bash
cd core
go test -tags "publicbox_live with_quic with_utls" -run Live -v ./internal/publicbox/
```

Still to come: WireGuard (sing-box's endpoint) and OpenVPN for the free
VPN sources, and the Gemini badge's real test through a config.

## Building the Android app

Same as upstream (`app/README.md`, `core/doc/DEVELOPMENT.md`): Go, Flutter
(the version in `.github/workflows/build.yml`), the Android SDK with the NDK
named in `app/android/app/build.gradle.kts`, a JDK 21, and gomobile.

```bash
cd core
gomobile bind -target=android -androidapi 24 -trimpath -tags "with_quic with_utls" \
  -ldflags "-s -w -X github.com/armanlife/arman-vpn-client/core/internal/version.Current=1.0.24" \
  -o ../app/android/app/libs/core.aar ./mobile
cd ../app
flutter pub get
flutter build apk --release --split-per-abi --dart-define=APP_VERSION=1.0.24
```

On GitHub: Actions › Build › Run workflow (on the branch) builds the
APKs as the `android` artifact. Without the `ANDROID_KEYSTORE_BASE64` and
`ANDROID_KEYSTORE_PASSWORD` secrets they are signed with a debug key, which
installs fine but cannot update a release signed with your own key later.

## Obfuscation

**R8 (Java/Kotlin):** already on for every release build. Flutter's Gradle
plugin turns on `minifyEnabled` and `shrinkResources` for release and adds
`app/android/app/proguard-rules.pro` to Android's optimize rules; R8 runs
in full mode by default on AGP 8+. The keep rules there are only what
native code reaches by name (tun2socks' JNI class, the gomobile core's
`go.*` and `mobile.*` classes), and `res/raw/nyx_keep.xml` keeps the
launcher icon variants the activity-aliases switch between.

**Dart:** not turned on in the build, on purpose, until it is tested on a
device: obfuscated Dart breaks code that reads type names at run time, and
stack traces then need the saved symbols. To try it:

```bash
flutter build apk --release --split-per-abi \
  --obfuscate --split-debug-info=build/symbols \
  --dart-define=APP_VERSION=1.0.24
```

Keep `build/symbols` (not in Git) to read crash traces:
`flutter symbolize -i <trace> -d build/symbols/app.android-arm64.symbols`.

**What it does and does not do.** NyxonFX is GPL-3.0 because Arman VPN is:
anyone who gets the app may ask for, read, change and share its full source,
and this repository is that source. Obfuscation only makes the *compiled
APK* harder to read back; it does not and cannot make the project
closed or proprietary, and the license and credits stay.
