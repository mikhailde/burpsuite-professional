# Burp Suite Professional for Arch Linux

A community-maintained PKGBUILD for Burp Suite Professional.

**Target Version:** `2026.12.4`

> **Disclaimer:** This project is not affiliated with or endorsed by PortSwigger Ltd. This repository provides only installation scripts and does not distribute any proprietary binaries or activation tools. To use Burp Suite Professional, a valid license is required. If you choose to use third-party agents (`loader.jar`) for educational or evaluation purposes, you do so at your own risk. Buy an official license for commercial use.

## Prerequisites

1. Install basic build tools and git:
   ```bash
   sudo pacman -S --needed base-devel git
   ```
2. Ensure Java 21+ is installed and set as your default Java environment:
   ```bash
   sudo pacman -S jre-openjdk
   # Check current version (must be 21+)
   java -version
   ```

## Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/mikhailde/burpsuite-pro-archlinux.git
   cd burpsuite-pro-archlinux
   ```

2. **Prepare the activation agent:**
   You must obtain the activation agent yourself. This PKGBUILD is configured for the agent from the **Nixon-H/burpsuite-professional-keygen** GitHub project.
   * Rename the downloaded `nixon.jar` to `loader.jar`.
   * Place `loader.jar` in the same directory as the `PKGBUILD`.
   * Verify the SHA-256 checksum: `671781ec9784e91ef947a0b1ff3f10790fe315c83d6c3d82166d8a1d10f5799d`

3. **Build and install:**
   ```bash
   makepkg -si
   ```
   *(This will download the official Burp Suite JAR, build the Arch package, and install it into `/opt/burpsuite-professional`).*

## Activation & Usage

1. Launch the keygen:
   ```bash
   java -jar /opt/burpsuite-professional/loader.jar
   ```
2. Launch Burp Suite:
   ```bash
   burpsuite-professional
   ```
3. Copy the license from the keygen to Burp.
4. Select **Manual activation**.
5. Copy the Request from Burp to the keygen, and paste the generated Response back to Burp.

## Updating

```bash
cd burpsuite-pro-archlinux/
git pull origin main
makepkg -si
```
