# ROCKER-OS 🤘

A KDE Plasma desktop that opens Linux, Windows and Android programs, by shortfatrocker / shortfat media.

## Features
- **Windows programs** (`.exe`, `.msi`) through Wine
- **Android apps** (`.apk`) through Waydroid
- **Linux programs** through apt and Flatpak
- Steam, GIMP, Firefox, LibreOffice and VLC
- IP camera viewing and recording with [OpenIPC Viewer](https://github.com/OpenIPC/viewer)
- Spotify, installed from Flathub on first boot of an installed system
- Black and orange theme, horns start button and graphical installer
- Extra firmware and a startup driver check

## Build the ISO on GitHub
This repository holds the project as `rocker-os.zip`, which the workflow in `.github/workflows/build.yml` unpacks and builds.

1. Open **Actions → Build ISO → Run workflow**.
2. When it finishes, download `rocker-os-iso` from **Artifacts**.

## Build locally
On a Debian 13 amd64 machine with internet and about 30 GB free:

    sudo apt install live-build unzip
    unzip rocker-os.zip
    sudo sh rocker-os/build.sh

## Try it
Boot the ISO in a virtual machine (4 GB RAM or more, 40 GB disk). Use the desktop installer icon to install it.

## Limits
- Some anti-cheat games, Windows drivers and Android apps needing Google certification will not work.
- Android apps need a Wayland session and may struggle in virtual machines.
- The NVIDIA driver is skipped with Secure Boot on, and it can affect Android apps.
- The first launch of Android or Steam needs internet.

## Status
Version 0.4, experimental. An earlier build booted in VirtualBox; newer features are not fully tested. Back up your data before installing on a real computer.

## Credits and licence
Based on [Debian](https://www.debian.org). ROCKER-OS is not affiliated with or endorsed by Debian.

The build scripts are MIT licensed. Bundled software keeps its own licences, and product names belong to their owners. The shortfat media name and logos, and the ROCKER-OS logo, are not covered by the MIT licence.
