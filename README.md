# FNStrap

Fast Flag control panel for Linux (GTK 4).

## Install (v1.0.1)

```bash
curl -sSL https://raw.githubusercontent.com/funny44b5-a11y/FNStrap/main/install.sh | bash
```

Run after installation:

```bash
fnstrap
```

## What's New in v1.0.1

- Fixed `ModuleNotFoundError: No module named 'gi'` with automatic system `site-packages` / `dist-packages` discovery across Linux distributions.
- Added automatic dependency detection and installation (`pacman`, `apt-get`, `dnf`, `zypper`, `apk`, `xbps-install`, `emerge`, `pip`).
- Fixed false-positive "invalid FFlag" errors by expanding valid prefixes (`FLog`, `DFLog`, `SFLog`, `FInt64`, `DFInt64`, `SFInt64`, `FDouble`, `DFDouble`, `SFDouble`, `FVariable`, `DFVariable`, `FDebug`, `DFDebug`).
- Improved FFlag search to prioritize exact and prefix matches by FFlag name.
- Full English UI.
