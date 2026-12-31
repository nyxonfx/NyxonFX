<div align="center">

**English** &nbsp;·&nbsp; [فارسی](docs/readme/README_fa.md)

<br>

<img src="docs/readme/hero.jpg" alt="NyxonFX: free, open-source VPN for Android" width="100%">

<br><br>

<img src="docs/readme/logo.png" width="96" alt="NyxonFX logo">

# NyxonFX

**A free, open-source VPN for Android, built to stay connected.**<br>
Firefox's free 50 GB, public configs and Proton VPN's free plan, one neon-glass app.

<br>

[![Latest release](https://img.shields.io/github/v/release/nyxonfx/NyxonFX?style=for-the-badge&color=1FE5D2&label=release&labelColor=0B1330)](https://github.com/nyxonfx/NyxonFX/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/nyxonfx/NyxonFX/total?style=for-the-badge&color=00E5FF&label=downloads&labelColor=0B1330)](https://github.com/nyxonfx/NyxonFX/releases)
[![License: GPL-3.0](https://img.shields.io/badge/license-GPL--3.0-A46BFF?style=for-the-badge&labelColor=0B1330)](LICENSE)
[![Platform: Android 7.0+](https://img.shields.io/badge/Android-7.0%2B-39FF88?style=for-the-badge&logo=android&logoColor=white&labelColor=0B1330)](#-download--install)
[![Telegram](https://img.shields.io/badge/Telegram-@nyxonfx-2AABEE?style=for-the-badge&logo=telegram&logoColor=white&labelColor=0B1330)](https://t.me/nyxonfx)

[**Download**](#-download--install) &nbsp;·&nbsp; [Features](#-features) &nbsp;·&nbsp; [Screenshots](#-screenshots) &nbsp;·&nbsp; [Security](#-security--trust) &nbsp;·&nbsp; [FAQ](#-faq) &nbsp;·&nbsp; [Support](#-support)

</div>

> [!NOTE]
> **Unofficial.** NyxonFX is an independent project. It is not made by, affiliated with, or endorsed by Mozilla, Proton or Google.

---

## ✨ Features

<table>
<tr>
<td width="50%" valign="top">

### 🔥 Firefox IP Protection, 50 GB
Each free Firefox account carries Mozilla's 50 GB a month. **Create account** and **Sign in** open Mozilla's own page in the in-app browser, so your password goes to Mozilla, never to NyxonFX. Add several accounts and the app switches before one runs out.

</td>
<td width="50%" valign="top">

### 🌐 Public configs
Add subscription links or `vless` · `vmess` · `trojan` · `ss` · `hysteria2` · `tuic` links, ping them all and pick the fastest. Subscriptions refresh on their own on a timer you set.

</td>
</tr>
<tr>
<td valign="top">

### 🛰️ Smart server picking &nbsp;<sup>`coming with the sing-box engine`</sup>
Public configs gathered automatically from 10 built-in subscriptions (with CDN mirrors), tested and listed fastest first, an automatic switch when latency stays over **200 ms**, and a refresh every **45 minutes**. Arrives with the sing-box engine; until then the app says "coming soon" and never pretends to connect.

</td>
<td valign="top">

### 💜 VIP: the fastest config
The quickest config in your list wears the VIP badge, so the best choice is one glance away. It unlocks with a ⭐ on this repository.

</td>
</tr>
<tr>
<td valign="top">

### 🎨 6 NX themes + your own
**NX Teal** (charcoal matte, electric teal; the default), **NX Gold** (graphite, warm gold), **NX Violet** (near black, violet and magenta), **NX Light** (off-white, dark text, deep violet), **NX Dark** (true black for OLED, ice blue) and **NX Fire Gold** (black, fiery gold, ember glow): matte 3D cards, soft shadows, light on the phone, with **Full effects** for live glass. **Custom**: pick any accent (swatches or a full color picker), light or dark, background depth, card opacity, corners and glow, with a live preview; text size for every theme. Contrast is checked (WCAG AA).

### 🛡️ App icons
The **NX shield** is the main icon; **NX Hexagon**, **NX Neon**, **NX Halo** and **NX Silver** are alternates (Settings › Appearance › App icon), each an adaptive icon with a themed (monochrome) layer for Android 13+. **Auto** follows the theme.

</td>
<td valign="top">

### 🇮🇷 Bypass Iran & clean IP scanner
**Bypass Iran** sends Iranian sites and apps directly, so banking and local services keep working while you are connected. The **clean IP scanner** finds the quickest Cloudflare address on port 443 from your network and can put it into the chosen config.

</td>
</tr>
<tr>
<td valign="top">

### 🛡️ Proton VPN free plan
Sign up for Proton VPN's free plan in the in-app browser, then import the WireGuard file from Proton's downloads page and connect it from the Proton home (sing-box's WireGuard endpoint). Sign-up pages open through a free public config inside the app, so no other VPN is needed; if a page does not load, **Retry through another config** moves it to the next fastest one.

</td>
<td valign="top">

### ✉️ Automatic email creation
Can't reach the sign-up page, or don't know how to make an email? The **Automatic email creation** card on the Firefox and Proton homes sends a short request (your Telegram or Rubika ID and your email, behind a drag-the-letter security puzzle) to support, who make the email and send it to you. No password is ever asked for.

</td>
</tr>
<tr>
<td valign="top">

### 🧪 Compatibility test
**CONFIG TEST** on the platform compatibility matrix tests, step by step, which services open through which public config: YouTube, TikTok, Google, ChatGPT, messengers, social networks, work and cloud tools, app stores and news, each at several of its own destinations. Every service gets ✓ available, ⚠ slow or unstable, × failed, or unknown (never a guess), with the reason; the best route per service is ranked by stability, latency and success, with **Connect to this route** and details (latency, packet loss, encryption). Quick or full, low-data mode, quality history, a shareable report without config links, and your own service list.

</td>
<td valign="top">

### ⚡ Glitch cyberpunk splash
A neon-grid, glitching NFX intro, on a pure black launch screen. Full Persian (right to left) and English.

</td>
</tr>
</table>

<details>
<summary><b>⚙️ Everything in Settings</b></summary>

<br>

| Area | Options |
| --- | --- |
| **Connection** | Connection type (whole-device VPN, per-app, proxy only), auto-connect, kill switch via Android's Always-on VPN, reconnect on network change, IPv6 |
| **Iran** | Bypass Iran, per-app bypass list |
| **Anti-censorship** | WARP, TLS fragmentation (anti-DPI), relay and upstream proxy, from Arman VPN's engine |
| **Network** | Custom DNS, routing, MTU |
| **Ping** | Test URL, timeout |
| **Subscriptions** | Auto-update every N minutes |
| **Tools** | Clean IP scanner, battery optimization exemption, Quick Settings tile, Samsung Edge panel guide |
| **Data** | Import / export configs, back up and restore settings and configs, Firefox account backup, logs, clear cache |
| **Look** | Six NX themes (Teal, Gold, Violet, Light, Dark, Fire Gold) and Custom, text size, Full effects, app icon, language |

</details>

---

## 📸 Screenshots

<div align="center">

| Midnight Teal Glass | 3D Neon | Aurora | Obsidian |
| :---: | :---: | :---: | :---: |
| <img src="docs/readme/home_midnightTeal_en.jpg" width="190" alt="Home, Midnight Teal Glass"> | <img src="docs/readme/home_neon3d_en.jpg" width="190" alt="Home, 3D Neon"> | <img src="docs/readme/home_aurora_en.jpg" width="190" alt="Home, Aurora"> | <img src="docs/readme/home_obsidian_en.jpg" width="190" alt="Home, Obsidian"> |
| **Eclipse** | **Themes** | **Splash** | |
| <img src="docs/readme/home_eclipse_en.jpg" width="190" alt="Home, Eclipse"> | <img src="docs/readme/themes_midnightTeal_en.jpg" width="190" alt="Themes page"> | <img src="docs/readme/splash_800.jpg" width="190" alt="Glitch cyberpunk splash"> | |

<sub>Rendered from the app's own UI code with sample data.</sub>

</div>

---

## 📥 Download & install

1. Open **[Releases](https://github.com/nyxonfx/NyxonFX/releases/latest)** and download the APK:
   - `arm64-v8a`: fits almost every phone from the last several years.
   - `universal`: works on every phone (larger file).
2. Open the file and allow **Install unknown apps** for your browser or file manager when Android asks.
3. *(Recommended)* [Verify the signature](#-security--trust) before you install.
4. Open NyxonFX, accept the rules, allow the VPN connection, and pick **Firefox 50GB** or **Public Configs**.

NyxonFX needs **Android 7.0 or newer**. It installs beside Arman VPN, with its own app id `com.nyxonfx.vpn`.

---

## ⚖️ How it compares

The risks of free VPN apps are measured, not guessed. A study of 283 Android VPN apps on Google Play¹ looked at a few things worth checking in any VPN. Here is where NyxonFX stands on each:

| What to check | **NyxonFX** | **The 283 Android VPN apps studied¹** |
| --- | --- | --- |
| Third-party tracking libraries | ✅ None included | 75% embedded them |
| Tunnel without encryption | ✅ Firefox mode: TLS tunnels (HTTP/2, HTTP/3) to Mozilla. Public configs: the protocol the config defines | 18% used no encryption |
| Says who runs the servers | ✅ Mozilla in Firefox mode; in public mode, the server you picked | 18% did not say |
| Source code you can audit | ✅ Full source, GPL-3.0 | Not measured |
| Signing fingerprint published | ✅ [Below](#-security--trust) | Not measured |

<sub>¹ Ikram et al., *An Analysis of the Privacy and Security Risks of Android VPN Permission-enabled Apps*, ACM IMC 2016 ([paper](https://research.csiro.au/isp/wp-content/uploads/sites/106/2016/08/paper-1.pdf)).</sub>

---

## 🛡️ Security & trust

- **No logs collected by NyxonFX.** The app has no account system of its own, no analytics and no ad SDK. Its connection log stays on your phone and leaves only if you choose to send it.
- **Open source.** Every line is here under the GPL-3.0; anyone can read it or build it.
- **Be clear about who carries your traffic.** In Firefox mode, traffic goes through Mozilla's servers. With a public config, it goes through whoever runs that server. Use configs you trust.
- **Signed APK.** Every official release is signed with the NyxonFX key. Check that the certificate matches before installing:

```
SHA-256  CC:8A:43:C2:1A:FE:B7:2B:92:22:D9:6C:6F:0E:C9:E5:7A:F4:8D:64:F6:89:7E:BF:70:45:66:2D:92:C0:64:11
```

```bash
apksigner verify --print-certs downloaded.apk | grep SHA-256
```

On the phone itself, an app such as [AppVerifier](https://github.com/soupslurpr/AppVerifier) can compare the fingerprint. **If it does not match, do not install it.**

---

## ❓ FAQ

<details>
<summary><b>Is NyxonFX really free?</b></summary>
<br>
Yes. No subscription and no ads. The Firefox mode uses Mozilla's free 50 GB a month per account; public configs are free servers shared by others.
</details>

<details>
<summary><b>How does the 50 GB plan work?</b></summary>
<br>
Each free Firefox account gets 50 GB a month from Mozilla. Create one or sign in from the Firefox 50GB tab; the page is Mozilla's own, shown in the in-app browser. With several accounts, NyxonFX moves to the next one before the current one runs out.
</details>

<details>
<summary><b>Can I connect through public configs today?</b></summary>
<br>
Importing, storing, pinging, subscriptions and the clean IP scanner work today. Carrying traffic through public configs, the automatic best-per-country picking and the auto-switch come with the sing-box engine. Until then the app says "coming soon" rather than pretending to connect.
</details>

<details>
<summary><b>Mozilla is blocked on my network. What now?</b></summary>
<br>
Turn on <b>WARP</b> or <b>TLS fragmentation</b> in Settings. Both come from Arman VPN's engine and help reach Mozilla on filtered networks.
</details>

<details>
<summary><b>Why can't I update over another build?</b></summary>
<br>
Android only updates an app with one signed by the same key. Builds from forks or from CI without the release key use a different signature; uninstall them first, then install the official release.
</details>

<details>
<summary><b>Is it on Google Play?</b></summary>
<br>
No. Official builds are published only on this repository's <a href="https://github.com/nyxonfx/NyxonFX/releases">Releases</a> page.
</details>

---

## 🛠️ Build from source

NyxonFX builds like Arman VPN: Go and gomobile for the core, Flutter for the app. See [docs/NYXONFX.md](docs/NYXONFX.md) for the exact commands and what is still to come, and [app/README.md](app/README.md) and [core/doc/DEVELOPMENT.md](core/doc/DEVELOPMENT.md) for upstream's details. On GitHub, **Actions › Build › Run workflow** builds the APKs.

---

## 💬 Support

<div align="center">

[![Telegram](https://img.shields.io/badge/Telegram-@nyxonfx-2AABEE?style=for-the-badge&logo=telegram&logoColor=white)](https://t.me/nyxonfx)
[![Email](https://img.shields.io/badge/Email-nyxonfx@gmail.com-EA4335?style=for-the-badge&logo=gmail&logoColor=white)](mailto:nyxonfx@gmail.com)

Found a bug? [Open an issue](https://github.com/nyxonfx/NyxonFX/issues/new/choose). If NyxonFX helps you, a ⭐ helps others find it.

</div>

---

## 🙏 Credits

- Created & designed by **Ramin**.
- Based on **[Arman VPN](https://github.com/armanlife/arman-vpn-client)** (armanlife/arman-vpn-client), GPL-3.0: the Go core, the Firefox account engine, WARP and the Android VPN service are the work of armanlife and its contributors.
- Theme settings: the color picker (grid, spectrum, sliders) and swatches of Themes › Custom, and the text-size idea, are ported from **[FlClashX](https://github.com/flclashx/FlClashX)** (GPL-3.0, a fork of FlClash by chen08209): `app/lib/nyx/nyx_palette.dart`.
- Fonts: Inter, Orbitron, Lalezar, Vazirmatn, Space Grotesk, JetBrains Mono and Sora (SIL OFL). Flags: flag-icons (MIT).

## 📄 License

NyxonFX is free software under the **[GNU General Public License v3.0](LICENSE)**. You may use, study, change and share it under the same license, and the source stays open.

**Trademark.** The NyxonFX name, logo, NX mark, icons and artwork are not covered by the GPL and may not be used in forks or copies without written permission; forks must rename. See **[TRADEMARKS.md](TRADEMARKS.md)**.

**Disclaimer.** NyxonFX is an unofficial client, not affiliated with, sponsored or endorsed by Mozilla, Proton or Google. "Firefox" is a trademark of the Mozilla Foundation. Use it lawfully where you live.

<div align="center">
<br>
<img src="docs/readme/logo.png" width="40" alt="NFX">
<br>
<sub>Created & designed by Ramin · Based on Arman VPN (armanlife/arman-vpn-client), GPL-3.0</sub>
</div>
