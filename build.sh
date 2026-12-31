#!/bin/sh
# Run on Debian 13: sudo apt install live-build && sudo ./build.sh
set -e
cd "$(dirname "$0")"
[ "$(id -u)" = 0 ] || { echo "Run with sudo." >&2; exit 1; }
command -v lb >/dev/null || { echo "Install live-build first." >&2; exit 1; }
lb clean
# File permissions can be lost when the project is uploaded through a browser.
chmod +x config/hooks/normal/* config/includes.chroot/usr/local/bin/*
# Full boot themes plus our splash (BIOS and UEFI menus).
mkdir -p config/bootloaders
cp -an /usr/share/live/build/bootloaders/. config/bootloaders/
find config/bootloaders -name 'splash.svg*' -delete
# Names shown in the boot menus
grep -rIl 'Debian' config/bootloaders | xargs -r sed -i 's/Debian GNU\/Linux/ROCKER-OS/g; s/Debian/ROCKER-OS/g'
lb config --distribution trixie --architectures amd64 \
  --archive-areas "main contrib non-free-firmware" \
  --binary-images iso-hybrid --debian-installer none \
  --iso-volume ROCKER-OS \
  --image-name rocker-os-media-os \
  --iso-application ROCKER-OS --iso-publisher ROCKER-OS \
  --bootappend-live "boot=live components quiet splash hostname=rocker-os username=rocker user-fullname=ROCKER-OS"
lb build
ls ./*.iso >/dev/null
sha256sum ./*.iso > SHA256SUMS
