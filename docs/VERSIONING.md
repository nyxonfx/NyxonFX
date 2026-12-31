# NyxonFX versioning & in-app updates

## Version number

| Place | Role |
| --- | --- |
| `app/pubspec.yaml` → `version: X.Y.Z+BUILD` | Source of truth for the package |
| `--dart-define=APP_VERSION=X.Y.Z` | Runtime `appVersion` in `app/lib/app_info.dart` |
| Git tag `vX.Y.Z` | GitHub Release |
| `.github/updates.json` | What installed apps are offered |

Bump **patch** for fixes, **minor** for features (layouts, compat test), **major** only for breaking changes.

Current integration line: **1.0.25** (`pubspec` on `nyxonfx-layouts` / `integration`).

## Update flow (Android)

1. App starts → `checkForUpdate(check: automatic)` reads **stable** from the manifest.
2. If `newerVersion(remote, appVersion)` → show `NyxUpdateDialog`.
3. `mandatory: true` → user should update before continuing (no casual dismiss path for required builds).
4. `mandatory: false` → **Update now** or **Later**.
5. **Update now** downloads the APK inside the app (`ApkDownload` / `nyx/updater` channel), verifies size/SHA-256 when listed, then opens the system installer.
6. On failure → retry or open the release URL in the browser.
7. Manual check from Settings uses **latest** in the manifest.

Manifest URL (default):

- `https://raw.githubusercontent.com/nyxonfx/NyxonFX/main/.github/updates.json`
- Mirror: jsDelivr `@main/.github/updates.json`

## Publishing a new build

1. Merge the intended code to `main` (prefer `integration` after local conflict resolution).
2. Build signed APKs (`arm64`, `universal`, …).
3. Create GitHub Release `vX.Y.Z` and upload assets with stable names, e.g.:
   - `NyxonFX-arm64.apk`
   - `NyxonFX-universal.apk`
   - `SHA256SUMS.txt` (+ `.sig` when available)
4. Edit `.github/updates.json` on `main`:
   - set `platforms.android.stable.version` / `latest.version` to `X.Y.Z`
   - set `base_url` to that release download prefix
   - set `notes` (bullet list of what is new, FA + EN if you like)
   - set `mandatory` only when the update is required for security or a broken previous build
5. Wait a minute for raw/jsDelivr cache; open an older install and confirm the dialog.

## Integration branch policy

| Branch | Purpose |
| --- | --- |
| `main` | Public releases + manifest |
| `integration` | Layouts base (`nyxonfx-layouts`) + ongoing merges |
| `nyxonfx-all` | Updater UI + broader feature bag (resolve into `integration` locally) |
| PR #5 / #6 | Blocked by conflicts — do **not** force-merge dirty |

### Local merge (recommended)

```bash
git fetch origin
git checkout integration
git merge origin/main          # bring README, TRADEMARKS, updates.json
# resolve conflicts: keep layout files from integration; keep docs from main
git merge origin/nyxonfx-all   # updater dialog + related
# resolve: prefer nyx_layout* from integration; take nyx_update_* from all
flutter analyze
# device smoke test, then:
git push origin integration
# open PR integration → main when green
```

## Smoke test before tagging

- [ ] Home connect / disconnect (Firefox + one public config)
- [ ] Themes → each of Neon Glass, AMOLED Pulse, Dynamic Aurora + glass/blur sliders
- [ ] Compat test on one config (YouTube / Gemini / ChatGPT row)
- [ ] Update dialog opens when manifest version is higher (test build with lower APP_VERSION)
- [ ] Optional update can be dismissed; mandatory cannot be skipped casually
- [ ] APK download + install permission path on Android 8+
