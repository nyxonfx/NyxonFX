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
| `app/lib/nyx/nyx_settings_page.dart`, `nyx_accordion.dart` | Settings: color-coded accordion sections with sub-headings |
| `app/lib/nyx/nyx_app_icon.dart` | Settings › Appearance › App icon: Auto (follows the theme) and the eight 3D icons |
| `app/lib/nyx/remote_config.dart` | `remote/config.json`: silent values and one-time notices |
| `app/lib/nyx/advanced/` | Settings › Advanced features: seven opt-in modules, one folder each (below) |
| `app/tool/nyx/nyx_icons_3d.py` | Makes the 3D launcher icons (adaptive + legacy mipmaps, `assets/nyx/icon_*.webp`) |
| `app/tool/nyx/nyx_icons.py` | The older flat neon icons from `mark_source.png` (overwrites the 3D ones if run) |

## Features

- **Home, two modes.** Public Configs (sing-box, below) and Firefox 50GB
  (upstream's engine: quota ring, accounts with auto-switch, in-app sign-up
  and sign-in). Both share the 3D stage (power button, location line, stat
  pills). Each mode has its own accent, blended smoothly on a switch
  (`NyxModeTint` in `nyx_stage.dart`): Public Configs keeps the theme's
  accent; Firefox 50GB glows orange `#FF7139` into violet `#9059FF` (rims,
  stage glow, quota ring, a faint background wash).
- **Configs tab.** Subscriptions and share links, real-delay pings, VIP and
  Gemini badges, and the free sources: Firefox 50GB, Hiddify / V2Ray,
  Proton VPN (in Proton's purple `#6D4AFF` / lavender `#B3A2FF`: sign up,
  download a WireGuard file, import it) and WireGuard. WireGuard profiles
  (Proton's included) are imported and kept, but not connected yet: the
  sing-box engine has no WireGuard endpoint registered.
- **Themes.** Styles (3D Neon first and default, Midnight Teal, Aurora,
  Eclipse, Obsidian, ...), neon presets or a custom color, Dynamic color,
  AMOLED black, glass opacity and blur, animated backgrounds.
- **Settings.** Animated accordion sections, each with its own beveled
  neon rim and icon color, and sub-headings that group related rows:

  | Section | Color | Sub-headings |
  | --- | --- | --- |
  | Connection | cyan `#00E5FF` | Start & reconnect, How traffic goes |
  | Security & privacy | violet `#9B5CFF` | Protection, Transparency |
  | Network & DNS | ice `#8FD8FF` | DNS & IP, Routing & tunnel |
  | Anti-filter | green `#39FF88` | Bypass, Scanners |
  | Servers & configs | teal `#1FE5D2` | Servers, Configs & subscriptions, Public configs engine |
  | Appearance | magenta `#FF2BD6` | Look (language, themes, app icon), Shortcuts & notifications |
  | Tools & diagnostics | gold `#FFB547` | Diagnostics (Connection Doctor, logs, error report), Maintenance |
  | Backup & data | coral `#FF7A59` | Backup, Reset |
  | About & support | silver `#C9D3DD` | |

  Also: Trust & privacy page, one-time account notice before the first
  Firefox sign-in, sanitized error report.

## App icons

The main icon is the **NX shield** (`IconNX`, the manifest's default and
the application icon `ic_launcher`/`ic_launcher_round`); alternates are
**NX Hexagon**, **NX Neon**, **NX Halo** and **NX Silver** (`IconHex`,
`IconNeon`, `IconHalo`, `IconSilver`), made by
`app/tool/nyx/nyx_launcher_icons.py` from the artwork in
`app/tool/nyx/icon_sources/`. The script fits each picture's background as a
smooth surface and un-blends every pixel from it (the neon glow keeps a soft
alpha), then writes per icon: the adaptive foreground (emblem in the 66 dp
safe zone), `drawable/nyx_icon_bg_<name>.xml` (radial gradient of the
artwork's own dark colours), `drawable-nodpi/ic_launcher_<name>_monochrome.png`
(themed icons, Android 13+), `mipmap-anydpi-v26/ic_launcher_<name>[_round].xml`,
legacy square and round `.webp` mipmaps and the picker's
`assets/nyx/icon_<name>.webp`. For the shield it also writes the Play
store icon (`android/app/src/main/ic_launcher-playstore.png`), the Windows
`.ico` and the Linux `app_icon.png`. `--preview DIR` writes the emblem on
transparency and an adaptive-shape sheet per icon.

The picker (Settings › Appearance › App icon) shows the five, then the
teal, gold and violet 3D tiles (`tool/nyx/nyx_icons_3d.py`) that **Auto**
uses: Teal → teal, Gold and Fire Gold → gold, Violet and Light → violet,
Dark → the shield, Custom → the nearest of the three. Cyber Cyan, Toxic
Green, Hot Magenta, Ice Blue and Obsidian left the picker; their aliases
stay in the manifest and `NyxBridge.ALIASES` so a phone with one enabled
keeps a launcher entry, and `migrateAppIcon()` moves a saved choice of one
to the shield at the next start. Switching enables one alias and disables
the others; some launchers take a few seconds, or move the icon.
`res/raw/nyx_keep.xml` keeps every `ic_launcher*` from resource shrinking.

## Themes

Six presets (`NyxStyle`: nxTeal, nxGold, nxViolet, nxLight, nxDark,
nxFireGold) and `custom`. A theme is a `NyxSpec` (base, card and accent
colours, light or dark, radius, glow); `NyxLook.spec` returns the preset's
or builds the custom one (`customSpec`: accent `custom_accent`, `custom_light`,
`custom_shade` depth, `glass_opacity`, `custom_radius`, `custom_glow`).
The custom accent is nudged to stand 3:1 against its cards
(`readableAccent`); button labels use `onAccent` (WCAG). `NyxColors.text`
and `.muted` follow a light theme (`NyxColors.useLight`, set in `app.dart`,
which rebuilds every page once when it flips). `text_scale` (85–130 %)
applies to every theme. The colour picker (`nyx_palette.dart`) is ported
from FlClashX (GPL-3.0). Tests: `test/themes_test.dart`.

## Remote config (`remote/config.json`)

The app reads `remote/config.json` from this repository's `main` branch
(raw.githubusercontent.com, then the jsDelivr mirror) at start and every 4
hours; a build can point elsewhere with `--dart-define=REMOTE_CONFIG_URL=`
and `REMOTE_CONFIG_MIRROR=`. The last good copy is kept
(`nyx-remote-config.json`); any failure keeps it or the built-in defaults,
silently. A file whose `schema` is not `1`, or whose sections are not
objects, is ignored.

```json
{
  "schema": 1,
  "update": {
    "latest": "1.0.24", "min": "1.0.24", "major": false,
    "url": "https://github.com/nyxonfx/NyxonFX/releases/latest",
    "notes_fa": "", "notes_en": ""
  },
  "public": {
    "sources": ["https://..."],
    "switch_ms": 330,
    "refresh_min": 45,
    "per_country": 5
  },
  "announcement": {
    "id": "2026-12-news", "title_fa": "", "title_en": "",
    "body_fa": "...", "body_en": "...", "url": ""
  },
  "maintenance": {
    "id": "2026-12-maint", "title_fa": "", "title_en": "",
    "message_fa": "...", "message_en": "...", "url": ""
  },
  "emailRequestUrl": "https://nyxonfx-email-request.SUBDOMAIN.workers.dev/request"
}
```

- `update`: with `major: true` and `latest` newer than the app, a one-time
  notice (`notes_*`, `url`).
- `announcement`, `maintenance`: shown once per `id` (remembered in
  `nyx-remote-seen.json`); `null` for none. A notice needs a body in at
  least one language.
- `public`: the sing-box engine's defaults. `switch_ms` (50–5000) becomes
  `max_delay_ms`, `refresh_min` (5–1440) and `per_country` (1–50) keep
  their names, and `sources` (https only) replaces the built-in list (the
  default list means the engine's own). Out-of-range values keep the
  default. They are applied silently to every setting the user has **not**
  changed in Settings › Servers & configs › Public configs engine; what the
  user set there always wins (`public_keys` in `nyx-prefs.json`).
- `emailRequestUrl`: the deployed email-request relay
  (`docs/relay/email-request-worker`) the "Automatic email creation" form
  posts to. Only an `https` address other than the placeholder is used;
  empty or missing keeps the built-in one (`EMAIL_REQUEST_URL` at build
  time, a placeholder by default), and with no usable address the form
  offers "Copy and send on Telegram @nyxonfx" instead of sending.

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

**Settings** (`nyx-public-settings.json`, Settings › Servers & configs ›
Public configs engine; defaults from `remote/config.json`, see above):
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

## Advanced features (opt-in modules)

Settings › **Advanced features** (قابلیت‌های پیشرفته), between Tools and
Advanced. Seven modules, each with its own switch and **all off by
default**; the switches and the modules' settings are in
`nyx-advanced.json` (`AdvancedPrefs`). A module that is off starts
nothing: no timer, no native call, its page is never built.
`AdvancedFeatures.boot` (from `nyx_shell.dart`) reads the file and starts
only what is on. Native side: channel `nyx/advanced` (`NyxAdvanced.kt`)
and three calls added to `nyx/tunnel` (`probe`, `speedTest`, `chainLink`;
`core/mobile/advanced.go`). Strings: `tool/nyx/advanced_strings.py`
(English and Persian; other languages fall back to English). Tests:
`app/test/advanced_test.dart`, `core/internal/publicbox/{chain,speed,stealth}_test.go`.

| Module | Folder | Real now | Limits / pending |
| --- | --- | --- | --- |
| Smart Kill Switch & Network Lock | `killswitch/` | Always-on + lockdown steps and a button to Android's VPN settings (the only system-level kill switch). Auto-reconnect: a public tunnel that dropped by itself (VPN up with no config, or down with an error) is started again (15 s, then backing off to 5 min); a clean stop by the user is respected; a Firefox engine in error gets `retryNow`. Network Lock: trusted Wi-Fi names and/or mobile data; on an untrusted network with no VPN it warns (notification) or connects the engine last used. | Runs only while the app's process lives (open, or kept by a connected VPN). The Wi-Fi name needs the location permission (requested only from "Trust the current Wi-Fi"; manifest now lists `ACCESS_FINE/COARSE_LOCATION`, `ACCESS_WIFI_STATE`). |
| Speed test & smart select | `speedtest/` | Download test (up to 10 MB from `speed.cloudflare.com/__down`, 15 s cap) through the connected or chosen public config, in sing-box (`publicbox.SpeedTest`). Smart select: the 12 most promising own configs, each probed 5× (`publicbox.Probe`: median, jitter, loss; score = median + 2×jitter + 15 ms per lost %), "Connect to best", and Auto select (best becomes the chosen config at start). TCP pings stand in off Android. | Firefox 50GB is not speed-tested (the app is outside its VPN; Connection Doctor covers it). |
| One-click profiles | `profiles/` | Max privacy, High speed, Streaming, Gaming: each writes existing settings only (DNS servers, `network.hello_split`, WARP fallback, Iranian sites direct + Data Saver, public engine switching thresholds; Max privacy also sets whole-device). The active one is shown, or "changed since" when the settings no longer match. | The Firefox engine applies core settings at its next connect. |
| Smart split tunneling | `split/` | Builds on upstream's per-app list: Gaming / Streaming presets (Android's app category, then known packages), group filters, search, per-app switches, mode (bypass / only). New: "Apply to public configs too" (off by default) makes `PublicVpnService` use the same list. | Apps without a category and not in the known lists fall under Other. |
| Stealth mode | `stealth/` | One switch. Firefox 50GB: `hello_split: sni` and WARP as automatic fallback (previous values kept and restored on off). Public configs: `publicbox` Settings `stealth` sets sing-box `tls.fragment` + `record_fragment` on the running TLS config (not Reality, QUIC or WireGuard; a chain's entry too) from the next connect. | ECH is automatic in the core where the relay's name publishes a key; it is described, not forced. |
| Multi-Hop | `multihop/` | Real: `nyxchain://?entry=<b64url>&exit=<b64url>#name` (`publicbox/chain.go`) runs the exit with `detour` = entry in one sing-box; connect and test from the page; the auto switch never swaps a chain for a pool config. The Firefox front hop (public config → Mozilla) is shown beside it. | A Hysteria2/TUIC exit needs an entry that carries UDP. Chains use the configs in the Configs tab (not WireGuard profiles yet). |
| Privacy report | `privacy/` | Today / month through the tunnel and direct (Data Saver's meter), Firefox 50GB today and 7 days (core counter), session time, who carries the traffic now, and plain statements (no analytics/ads/accounts/servers; logs on the phone; what the app downloads). Built on the phone; sends nothing. | Per-session byte counts are not kept by the engines; session is shown as time. |

Nothing in these modules is marked "pending sing-box": the engine is
integrated, and every tunnel feature above runs on it. What needs a phone
to confirm is listed under Untested.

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

## State and how to resume (2026-12-30)

Everything below is on `nyxonfx-update-2` (1.0.25+286; PR #4 merged into
`main` before it). Update 2 adds, on top of `main`: six NX themes and a
custom theme, the NX shield icon and four alternates, Smart
Activate, per-config service test, usage, QR share, the home-screen widget,
Proton VPN back as a mode, the sign-up fallback, automatic email creation
and the compatibility test. Nothing of it is released or merged yet.

### Done

- **Icons and themes** (2026-12-30): the NX shield is the main launcher
  icon; NX Hexagon, Neon, Halo and Silver join the picker (see App icons).
  NX Light, NX Dark and NX Fire Gold join the three NX themes, plus Custom
  with a live preview and text size (see Themes).
- **v3 redesign**: beveled 3D cards, accordion settings, refreshed homes.
- **Mode hub** (`app/lib/nyx/nyx_mode_hub.dart`): one 3D card on the home
  with Public configs, Firefox 50GB and Proton VPN tiles; each opens its own
  home (`_mode` 0/1/2 in `nyx_shell.dart`; a connected `wg://` config shows
  the Proton home). Proton was out of the UI from 91d00bf and is back in
  update 2; Windscribe is gone for good (only Firefox and Proton sign-up).
- **Main home** (Public configs) follows the v3 mockup: "N" mark in the top
  bar (`nyx_marks.dart`), Hiddify-style and Firefox-style logos on the hub
  tiles, leaning server rows, one glass bottom bar (the Firefox home keeps
  tilted tiles). Firefox home: the tilted Free 50 GB Plan card, Signed in,
  Create account / Sign in, Accounts with auto-switch, then the portal.
  Settings: rails and grouped cards (Connection, App, Data, About) on top,
  every setting still in the sections below (`nyx_settings_overview.dart`).
- **Warp Portal** (`nyx_warp_portal.dart`): the connect button of the
  Firefox and WireGuard homes (CustomPainter + Matrix4, no new
  dependencies): a tilted titanium ring with engraved ticks and an NX
  monogram, an iris of 9 brushed-metal blades. Off: iris shut, matte, faint
  accent edge. Connecting: blades turn and open halfway over a vortex in the
  mode's colors, sparks on the rim. Connected: iris open on a glowing
  wormhole with star streaks, NYXONFX lit along the rim. Ticks only while
  connecting or changing state; still frames with reduced motion.
- **Liquid Metal Orb** (`nyx_liquid_orb.dart`): the Public-configs home's
  connect button (silver liquid off, vortex + teal orbit ring connecting,
  teal plasma + NYXONFX connected; waves run 8 s after connecting, then
  hold still).
- **WireGuard** (`core/internal/publicbox/wireguard.go`): a standard `.conf`
  (Proton free, WARP, any WireGuard file) becomes a `wg://` link
  and runs on sing-box's WireGuard endpoint (userspace stack: the
  `with_gvisor` tag, added to the Android bind and CI). Tests convert a
  sample `.conf` into options sing-box accepts and start the endpoint.
  Home: `proton_home.dart` (Proton sign-up and downloads rows, import,
  choose, connect, the email-request card).
- **Data Saver** (`core/internal/saver`, `core/mobile/saver.go`): off by
  default. On: Iranian domains (lists + routing folder's `geosite:ir`,
  `geoip:ir`) leave sing-box through a direct outbound and known Iranian
  apps are left out of the public VPN (next connect). The usage meter
  (domestic vs international, "saved ≈" with the operator caveat) runs
  always and is shown on the Public-configs home. Settings › Servers.
- **Firefox front hop** (`core/mobile/fronthop.go`): Relay (default, changes
  nothing), WARP, Public config (a sing-box hop as the engine's upstream
  SOCKS5), Auto (= Relay for now). Applied when the Firefox engine starts.
- **Sign-up help**: Mozilla's and Proton's pages open in the in-app browser
  through the core's sign-up proxy (`core/mobile/signup_proxy.go`, loopback
  CONNECT to :443 only, armed while the page is open, via the page's own
  config / the running public config / front hop / the pool's best, each
  tested first). `nyx/signup_route.dart` opens it with progress text; a page
  that has not loaded in 35 s (or whose main frame fails) shows a fallback
  panel: Retry through another config (`SignupProxyNext`: the pool's next
  fastest not yet tried for the page), Try again, TLS fragmentation
  (Mozilla's page through the core's sign-in proxy), the services' other
  official addresses (through the proxy) and the phone's browser. "Sign-up
  guide" panels (`nyx_signup_guide.dart`). Nothing is auto-filled.
- **Automatic email creation** (`nyx/email_request.dart` logic,
  `nyx/email_request_ui.dart` UI): a card on the Firefox and Proton homes,
  an intro dialog in the theme's accent (Lalezar, OFL), a form (Telegram or
  Rubika ID, contact email) with a drag-the-O letter puzzle; it posts to the
  relay `docs/relay/email-request-worker` (Cloudflare Worker, Telegram Bot
  API, KV) at `emailRequestUrl` from the remote config, through the sign-up
  proxy first. Until the worker is deployed and the URL set, the form
  offers Copy + Telegram @nyxonfx instead. Setup: that folder's README.
- **Compatibility test** (`nyx/compat_test.dart` logic, `nyx/compat_test_ui.dart`
  UI; core `publicbox/compat.go`, `mobile.PublicCompatTest`, channel
  `nyx/tunnel` `compatTest`): built on the per-config service test. The core
  runs one config on its own, samples the route (median delay, loss), fetches
  each service at several destinations (light: 16 KB, main one only), in full
  runs also looks each name up with the app's DNS (block-page poisoning), and
  answers ok / slow / blocked / fail / unknown with a reason. The app tests up
  to 3 routes (quick) or 5 (full), 1 in low-data mode, the connected config
  first, then one alternate route for what failed; ranks routes per service
  (state, loss, latency); keeps results in memory with their time (stale
  after 30 min) and only a quality history (`nyx-compat-history.json`: time,
  average ms, success %; 7 days). Settings in `nyx-compat.json` (mode, low
  data, auto test, auto switch, animations, disabled ids, the user's own
  services). Card on the Public-configs home (when the engine is there) and
  the Firefox home (Android); panel from CONFIG TEST. Shared report has no
  config links or addresses; the raw config is only in a route's details.
- **Block page fast fail**: configs whose server name resolves to
  10.10.34.x fail their test at once.
- **CI**: the android job checks the release keystore opens (alias
  `release`, store password = key password) before building and prints its
  SHA-256; it falls back to the debug key only without the secrets.
- Native channel `nyx/saver` (`NyxSaver.kt`).

### Skipped

- Lantern (closed protocol).
- OpenVPN files (no engine).
- Auto front hop that tries WARP then a public config by itself; Auto is
  Relay plus the engine's own WARP fallback.
- Data Saver's "leak" alert UI (the core still counts known Iranian sites
  that went through the tunnel; `Summary.leaks`).

### Untested on a phone

- Advanced features (`nyxonfx-advanced`): the Kotlin side (`NyxAdvanced.kt`,
  the per-app list in `PublicVpnService`) was not compiled here (no
  Android SDK); Network Lock's Wi-Fi name with the location permission;
  Stealth's sing-box fragmentation against a real filter; a chain through
  two real servers; the speed test's numbers against a known line.

- WireGuard handshake and traffic through Proton / WARP files (only config
  conversion and endpoint start are tested).
- Data Saver direct routing and app exclusion on a real VPN; the meter's
  numbers against an operator's bill.
- Front hop WARP / Public on the Firefox engine (WARP may still look Iranian
  to Mozilla; Public is the reliable path).
- The sign-up proxy with Android's WebView `ProxyController` on Proton
  (captcha and email steps), and Retry through another config on a phone.
- The compatibility test on a phone (destinations chosen per service may
  need tuning: some answer 403 to non-browser clients and are read through
  the same region/bot-check rules as the service test).
- The email-request relay end to end (needs the worker deployed, its
  secrets and webhook set, and `emailRequestUrl` on `main`).
- The holo cube's frame cost on low-end phones.
- The new launcher icons on real launchers (Pixel, Samsung One UI, MIUI),
  themed icons on Android 13+, and the move off a retired icon.
- NX Light and light custom themes on the home screens (portal, orb,
  mode hub were drawn for dark themes; they sit on the light page as dark
  objects): checked in widget renders of the Themes and App icon pages only.

### Resume

- Toolchains: Go per `core/go.mod`, Flutter `FLUTTER_VERSION` in
  `.github/workflows/build.yml`. Core checks: `go test -tags "with_quic
  with_utls with_gvisor" ./internal/publicbox/ ./internal/saver/ ./mobile/`.
- App: `flutter analyze` and `flutter test`; `update_manifest_test` fails
  only on arm64 hosts (it expects the x64 archive). Behind an HTTP proxy set
  `NO_PROXY=127.0.0.1,localhost` or the test runner cannot reach its own
  loopback socket.
- Relay: `node --test docs/relay/email-request-worker/worker.test.mjs`.
- Next: the Public-configs connect button redesign; on-device tests of the
  list above.
