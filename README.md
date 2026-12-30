# ROCKER-OS
Debian 13 + KDE Plasma (Wayland) that opens Linux, Windows (Wine) and Android (Waydroid) programs.

## Build
On a Debian 13 amd64 machine or VM with internet and about 30 GB free:

    sudo apt install live-build
    sudo ./build.sh

Boot the resulting .iso in a virtual machine first.

## Use
- .exe / .msi: double-click.
- .apk: double-click. The first time downloads Android.
- Linux: apt or Flatpak.

## Limits
Some anti-cheat games, Windows drivers, heavily protected software and apps that
require Google device certification will not work. NVIDIA graphics and VMs
without GPU support can be a problem for Waydroid.

## Status
Version 0.4. Static checks only: the ISO has not been built or booted.

## Licence
The scripts in this folder are MIT licensed. Bundled software keeps its own licences.

## Install
Boot the ISO, then open the installer icon on the desktop (Calamares).

## Build on GitHub
Push this folder to a repository, then run Actions > Build ISO. Download the ISO from the run's artifacts.

The shortfat media name and logos, and the ROCKER-OS logo, belong to shortfat media and are not covered by the MIT licence.
