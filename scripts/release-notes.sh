#!/usr/bin/env bash
# Prints a release's notes: the download links of its files under their
# fixed names. The links are releases/latest/download/<name>, so the list on
# every release, old ones included, fetches the newest files.
#
#   bash scripts/release-notes.sh
set -euo pipefail

repo="${GITHUB_REPOSITORY:-nyxonfx/NyxonFX}"
base="https://github.com/$repo/releases/latest/download"

row() { printf '| %s | [%s](%s/%s) |\n' "$1" "$2" "$base" "$2"; }

echo "## Download"
echo
echo "| System | File |"
echo "| --- | --- |"
row "Android (all phones)" NyxonFX-Android-universal.apk
row "Android ARMv8" NyxonFX-Android-arm64-v8a.apk
row "Android ARMv7" NyxonFX-Android-armeabi-v7a.apk
row "Android x86_64" NyxonFX-Android-x86_64.apk
row "Windows installer" NyxonFX-Windows-Setup-x64.exe
row "Windows portable" NyxonFX-Windows-x64.zip
row "Linux AppImage x86_64" NyxonFX-Linux-x86_64.AppImage
row "Linux AppImage ARM64" NyxonFX-Linux-aarch64.AppImage
row "Linux .deb amd64" NyxonFX-Linux-amd64.deb
row "Linux .deb ARM64" NyxonFX-Linux-arm64.deb
row "Linux .rpm x86_64" NyxonFX-Linux-x86_64.rpm
row "Linux .rpm ARM64" NyxonFX-Linux-aarch64.rpm
row "Linux tar.gz amd64" NyxonFX-Linux-amd64.tar.gz
row "Linux tar.gz ARM64" NyxonFX-Linux-arm64.tar.gz
row "Linux core amd64" nyxonfx-core-linux-amd64.tar.gz
row "Linux core ARM64" nyxonfx-core-linux-arm64.tar.gz
row "Linux core ARMv7" nyxonfx-core-linux-armv7.tar.gz
echo
echo "Checksums: [SHA256SUMS.txt]($base/SHA256SUMS.txt), signed: [SHA256SUMS.txt.sig]($base/SHA256SUMS.txt.sig)."
