<div align="center">
  <img src="assets/dragon-icon.png" width="128" alt="Obsidian Dragon application icon">
  <h1>Dolphin Dark Fantasy Edition</h1>
  <p>Gothic atmosphere. Native file management. An isolated Qt6 visual extension.</p>
  <a href="README.es.md">Español</a> · <a href="docs/CUSTOMIZATION.md">Customization</a> · <a href="https://github.com/EDER1002/dolphin-dark-fantasy/releases">Releases</a>
</div>

![Status: alpha](https://img.shields.io/badge/status-alpha-70508a) ![C++17](https://img.shields.io/badge/C%2B%2B-17-555) ![Qt6](https://img.shields.io/badge/Qt-6-555) ![License](https://img.shields.io/badge/license-GPL--3.0--or--later-555)

## Custom Background Showcase

![Dolphin Dark Fantasy on Arch Linux](screenshots/dolphin-dark-fantasy-showcase.png)

Real application screenshot using custom background artwork on Arch Linux and Hyprland. The illustrated background is not included in the published release.

## What is Dolphin?

[KDE Dolphin](https://apps.kde.org/dolphin/) is a free and open-source graphical file manager from the KDE community. It supports browsing, copying, moving, searching and organizing files, tabs, split views, previews and network locations. This project uses the installed Dolphin application, not a separate file manager or a fork.

## About

Dolphin Dark Fantasy Edition is an experimental C++17/Qt6 style plugin and launcher inspired by gothic fantasy. It draws custom artwork in the file view, adds SVG ornamentation and violet accents, and keeps the system's existing file and folder icon theme. The Obsidian Dragon icon identifies the themed launcher only. No global wallpaper, compositor configuration, MIME defaults or system packages are changed by the installer.

![Bundled original background artwork, not a Dolphin screenshot](assets/background.jpg)

The image above is the bundled background asset, not a screenshot. See [screenshot policy](screenshots/README.md). The public edition uses original geometric gothic artwork; the earlier private goblin reference is not distributed because its provenance is unverified.

## Install (Arch Linux)

Requirements: Dolphin built with Qt6, `qt6-base`, `qt6-svg`, CMake, C++ compiler, Python 3, Bash. Install missing dependencies yourself using a full Arch upgrade (`sudo pacman -Syu --needed dolphin qt6-base qt6-svg cmake gcc python`); do not perform partial upgrades. No root privileges are required for the project installer.

Download the ZIP or TAR.GZ from Releases, extract, enter its directory, then:

```bash
sha256sum -c SHA256SUMS
bash install.sh
```

The installer builds the plugin locally and requires an offscreen smoke test to pass before adding the launcher. It refuses to overwrite an existing installation. Launch `Dolphin Dark Fantasy` from your menu or run:

```bash
~/.local/share/dolphin-dark-fantasy-v0.1.2/run.sh
```

Keep the regular Dolphin launcher as a fallback. No default file manager association is modified. Normal Dolphin preferences are shared; this is visual isolation, not a security sandbox. An existing Dolphin process may affect launch routing; check the diagnostic messages if the style does not load.

## Customize

Replace the installed `assets/background.jpg` with your own JPEG, then restart the themed window. Edit `assets/theme.qss` for the installed widget stylesheet, or `assets/theme.qss.in` in source before installation. `assets/frame.svg` provides the frame graphics; `src/style.cpp` contains the Qt palette and artwork scaling logic. See [the full customization guide](docs/CUSTOMIZATION.md).

## Uninstall

Close themed windows, then run `~/.local/share/dolphin-dark-fantasy-v0.1.2/uninstall.sh`. The script checks its ownership marker before removing its own directory and matching launcher. It does not remove Dolphin or user documents.

## Status and compatibility

Alpha software. The v0.1.0 prototype was compiled and loaded in Arch Linux with Hyprland 0.57.2 and Dolphin 26.08.3; the v0.2.0 experimental branch was not retained. Version v0.1.2-alpha compiled successfully and passed its isolated Qt6 smoke test on Arch Linux. CI is configured to test Qt6 builds and a simulated graphics view, not a real Dolphin session. No pixel-perfect recreation of concept art, animated magic, or compatibility with every KDE version is promised. See [validation checklist](docs/TESTING.md).

## Documentation

[Installation](docs/INSTALLATION.md) · [Customization](docs/CUSTOMIZATION.md) · [Architecture](docs/ARCHITECTURE.md) · [Troubleshooting](docs/TROUBLESHOOTING.md) · [Security](SECURITY.md) · [Contributing](CONTRIBUTING.md) · [Changelog](CHANGELOG.md) · [Artwork provenance](ASSETS.md) · [Maintainer publishing](docs/PUBLISHING.md)

## License and credits

Project code: GPL-3.0-or-later (see [LICENSE](LICENSE)). Artwork scope and provenance: [ASSETS.md](ASSETS.md). Independent project, not endorsed by KDE. Dolphin and KDE belong to their respective projects. See upstream [Dolphin](https://invent.kde.org/system/dolphin) and [Qt](https://doc.qt.io/qt-6/qstyleplugin.html).
