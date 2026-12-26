# OSIRIS Linux

> **O**pen **S**ource, **I**mmutable, **R**esilient **I**nfrastructure & **S**ystem — a macOS-inspired desktop built on Fedora Atomic (`bootc`).

![OSIRIS Linux](files/system/usr/share/pixmaps/osiris-logo.png)

[![Build OSIRIS ISO](https://github.com/Blitz-512/osiris-linux/actions/workflows/build-iso.yml/badge.svg)](https://github.com/Blitz-512/osiris-linux/actions/workflows/build-iso.yml)

**OSIRIS Linux** is built for people who want a calm, cohesive, dark-first daily driver without spending their first weekend fighting dotfiles or terminal rebases. Every system layer is assembled reproducibly via BlueBuild on top of Fedora Atomic (`bootc`), pairing visual polish with atomic rollbacks and progressive security hardening.

## What OSIRIS Delivers

### Visual Cohesion & Desktop UX
- **Dark-Mode-First GNOME:** System dark preference enabled by default (`Adwaita-dark` / `prefer-dark`) so apps and shells stay consistent at night.
- **Opinionated Layout via `dconf`:** Pre-tuned desktop defaults (`01-desktop-layout`) for a cleaner, macOS-inspired workflow.
- **Matched Iconography & Cursors:** Ships with the **Kora** icon pack and **OSIRIS-Cursors** instead of mismatched fallback themes.
- **Custom Boot Splash:** `osiris-boot` Plymouth theme with a clean progress bar from power-on to login.

### Immutable & Resilient Architecture
- **Container-Native `bootc` Base:** System updates are delivered as versioned OCI images (`ghcr.io/blitz-512/osiris-linux`) rather than mutable in-place package drift.
- **Predictable Rollbacks:** Bad updates can be rolled back cleanly to the previous deployment.
- **Pinned Release Track:** `latest` follows the Fedora release configured in `recipe.yml` so major upgrades don't happen by accident.

### Security & Hardening Roadmap (Phase 5)
- **Kernel & Sysctl Tuning:** Hardened `sysctl` defaults to shrink attack surface without breaking everyday desktop apps.
- **Network Privacy:** NetworkManager MAC address randomization for safer roaming on public Wi-Fi.
- **Crash Hygiene:** Coredump restrictions to reduce accidental exposure of sensitive memory state.
- **Verified Image Delivery:** Signed container policies and reproducible ISO builds as release automation matures.

### Consumer-First App Model (Recommended)
- **Flatpak for Desktop Apps:** Keep GUI software isolated from the base OS image.
- **Distrobox / Toolboxes for Dev & CLI:** Isolate compilers, SDKs, or legacy tools instead of layering packages onto the host.

## Installation

### Recommended: ISO / USB Install
1. Download the latest **OSIRIS ISO** artifact from [Actions](../../actions) (or from **Releases** once tagged).
2. Flash it to a USB drive using Fedora Media Writer, Ventoy, or BalenaEtcher.
3. Boot from the USB drive, complete installation, and reboot.

### Existing Fedora Atomic Users (Advanced)
If you already run a compatible Fedora Atomic system and want to switch in place:

```bash
sudo bootc switch ghcr.io/blitz-512/osiris-linux:latest
sudo systemctl reboot
