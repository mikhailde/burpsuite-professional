# Burp Suite Professional for Arch Linux

[![Burp Suite](https://img.shields.io/badge/Burp%20Suite-v2026.12.4-orange.svg)](https://portswigger.net/burp/pro)
[![Platform](https://img.shields.io/badge/Platform-Arch%20Linux-blue.svg)](https://archlinux.org)

A clean, community-maintained Arch Linux PKGBUILD recipe for **Burp Suite Professional**.

> **Disclaimer:** This repository contains only packaging scripts for Arch Linux and does not distribute proprietary binaries, licenses, or activation utilities. Burp Suite Professional is proprietary software of PortSwigger Ltd. For commercial operations, purchase an official license.

## Features

* **The Arch Way:** Fully managed via `pacman` with clean dependencies (`java-runtime-openjdk>=21`).
* **HiDPI Ready:** Scalable SVG vector icon integrated into the system `hicolor` theme.
* **Wayland & Performance:** Subpixel text anti-aliasing pre-configured; support for custom JVM memory tuning via `${BURP_JVM_OPTS}`.
* **Clean System:** Zero wrapper bloat, no residual temporary build files.

## Prerequisites

Ensure you have basic packaging utilities and Git installed:

```bash
sudo pacman -S --needed base-devel git
```

## Installation

1. **Clone this repository:**
   ```bash
   git clone https://github.com/mikhailde/burpsuite-pro-archlinux.git
   cd burpsuite-pro-archlinux
   ```

2. **Provide the Java Agent:**
   * Tested with the instrumentation agent by **Nixon-H** (available on GitHub).
   * Rename it to `loader.jar` and place it alongside the `PKGBUILD`.
   * Verify the SHA-256 checksum:
     ```text
     671781ec9784e91ef947a0b1ff3f10790fe315c83d6c3d82166d8a1d10f5799d
     ```

3. **Build and install:**
   ```bash
   makepkg -si
   ```
   *The script will automatically fetch the official desktop package from PortSwigger CDN, verify checksums, and install the package to `/opt/burpsuite-professional`.*

## Activation & Usage

1. Launch the agent management interface:
   ```bash
   java -jar /opt/burpsuite-professional/loader.jar
   ```

2. Launch Burp Suite:
   ```bash
   burpsuite-professional
   ```
   *(Or launch it from your desktop application launcher / rofi / dmenu).*

3. Complete the standard offline manual activation dialog.

## Maintenance

To update the package to future releases:
```bash
cd burpsuite-pro-archlinux/
git pull origin main
makepkg -si
```

To remove:
```bash
sudo pacman -Rns burpsuite-professional
```
