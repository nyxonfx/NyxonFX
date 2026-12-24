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
| `app/lib/nyx/public_tunnel.dart` | The interface a future engine answers (channel `nyx/tunnel`) |
| `app/lib/nyx/providers.dart`, `tunnel_profiles.dart` | Free VPN sources: Proton VPN, WireGuard, OpenVPN, Lantern |
| `app/lib/nyx/config_badges.dart` | VIP (fastest config, GitHub-star unlock) and Gemini badges |
| `app/lib/nyx/onboarding.dart`, `edge_panel.dart` | Rules, permissions, Samsung Edge panel guide |
| `app/tool/nyx/nyx_icons.py` | Makes every launcher icon from `mark_source.png` |

## Public configs: what works and what is to come

Works now: importing subscription links and config links, storing them
(`nyx-public-configs.json` in the app's data folder), TCP ping, choosing
one, exporting, and turning each into a sing-box outbound
(`PublicConfig.toSingBoxOutbound`). WireGuard and OpenVPN files import and
are stored (`nyx-profiles.json`).

Not in this build: carrying traffic through them. The plan:

1. Add sing-box (`github.com/sagernet/sing-box`) to `core/` behind a build
   tag, with a local SOCKS inbound on loopback and the chosen config as its
   only outbound. The core already depends on `sagernet/sing`, `sing-tun`
   and gVisor, so the extra size is sing-box's protocol packages
   (roughly 10–15 MB per ABI before compression).
2. Export `StartOutbound(json) / StopOutbound()` from `core/mobile` and
   answer channel `nyx/tunnel` (`available`, `start`, `stop`) in Kotlin.
3. Point the VPN's tun2socks at that SOCKS port instead of the Firefox
   proxy's while a public config is chosen.
4. WireGuard rides on sing-box's WireGuard endpoint. OpenVPN needs its
   own native library (OpenVPN 3 core) and is the last step.
5. Then the Gemini badge gets its real test: a request to
   `https://gemini.google.com` through the config during its ping.

Until each step lands, the app says "coming soon" and does not pretend to
connect.

## Building the Android app

Same as upstream (`app/README.md`, `core/doc/DEVELOPMENT.md`): Go, Flutter
(the version in `.github/workflows/build.yml`), the Android SDK with the NDK
named in `app/android/app/build.gradle.kts`, a JDK 21, and gomobile.

```bash
cd core
gomobile bind -target=android -androidapi 24 -trimpath \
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
