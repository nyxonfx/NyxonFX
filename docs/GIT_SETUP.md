# Git setup (NyxonFX)

## One-time machine config

```bash
git config --global rerere.enabled true
git config --global rerere.autoupdate true
git config --global mergetool.keepBackup false
git config --global pull.rebase false

# VS Code / Cursor
git config --global merge.tool vscode
git config --global mergetool.vscode.cmd 'code --wait --merge $REMOTE $LOCAL $BASE $MERGED'

# Or Meld on Linux
# git config --global merge.tool meld
```

## Conflict priority (this repo)

| Paths | Keep from |
| --- | --- |
| `app/lib/nyx/nyx_layout*` | `integration` / layouts |
| `app/lib/nyx/nyx_update*` | `nyxonfx-all` |
| `README.md`, `TRADEMARKS.md`, `.github/updates.json` | `main` |
| fonts / images / apk | binary (see `.gitattributes`) |

## After resolving

```bash
git diff --check
grep -R '<<<<<<' -n app docs || true
flutter analyze
```

## Release path

1. Merge `integration` → `main` when green
2. Actions → **Build** → Run workflow
3. Tag `vX.Y.Z`, upload APKs
4. Update `.github/updates.json` (`version`, `notes`, `mandatory`)
