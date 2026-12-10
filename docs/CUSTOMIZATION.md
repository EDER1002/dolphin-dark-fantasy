# Customization / Personalización

Close themed windows before editing. Back up your assets outside the install directory. The regular Dolphin launcher is unaffected by these project files. Use Bash for the examples.

| Source file | Installed counterpart | Purpose | Rebuild? |
|---|---|---|---|
| assets/background.jpg | assets/background.jpg | File view image, JPEG | No |
| assets/background.svg | assets/background.svg | Editable source of bundled artwork (export JPEG after editing) | No |
| assets/frame.svg | assets/frame.svg | Border image for toolbar, dock and status widgets | No |
| assets/theme.qss.in | assets/theme.qss | Widget colors, states, borders | No for installed QSS |
| assets/gem.svg | assets/gem.svg | Unused decorative resource | Not wired |
| assets/dragon-icon.png | assets/dragon-icon.png | Application launcher only | No |
| src/style.cpp | plugins/styles/libdarkfantasy.so | Palette, background painting, resizing | Yes |

## Background / Fondo

```bash
root="$HOME/.local/share/dolphin-dark-fantasy-v0.1.2"
cp -- "$root/assets/background.jpg" "$HOME/dfe-background-backup.jpg"
cp -- "$HOME/Pictures/my-background.jpg" "$root/assets/background.jpg"
```

Use an actual JPEG, preferably 1920x1080 and dark enough for white labels. On narrow windows, the existing cover fit crops edges. For contain fit, change `Qt::KeepAspectRatioByExpanding` to `Qt::KeepAspectRatio` in `src/style.cpp` and rebuild. To disable the image for one launch: `DFE_NO_ART=1 "$root/run.sh"`. The source package does not include the private goblin artwork. You can use a personal image you have permission to use locally.

## Colors / Colores

Edit installed `assets/theme.qss` for immediate-on-restart widget changes. In source, edit `assets/theme.qss.in`; the installer substitutes `@ASSETS@` with the installation path. The C++ `standardPalette()` in `src/style.cpp` sets Window `#100d17`, Base `#0b0911`, Button `#21182e`, Highlight `#62338e`, Text `#eee7f5`, Link `#c28aff`. Change both palette and QSS when making a full recolor. C++ changes require rebuild and reinstall. Preserve contrast for text, focus and disabled states.

## Frames / Marcos

Replace `frame.svg` with a 100x100 SVG or adjust QSS border-image slice values to suit the new dimensions. The current image is sliced 31 pixels on each edge; toolbar/dock/status use distinct border widths. `gem.svg` is not used by current rendering. No compositor decorations are included.

## Launcher logo / Logo

Replace installed `assets/dragon-icon.png` with a square PNG, preferably 256 or 512 pixels. The desktop file points directly to it. Do not change the system icon theme. Your launcher may cache icons until its next refresh. This does not change every window/taskbar icon because Dolphin retains its original Wayland application identity.

## Rebuild / Recompilar

From source run `cmake -S . -B build -DCMAKE_BUILD_TYPE=Release`, `cmake --build build --parallel 2`, `ctest --test-dir build --output-on-failure`. Back up local artwork, close themed windows, uninstall the exact old version, then `bash install.sh`. The installer never overwrites existing installations. Recompute the manifest only after intentional source changes, with `bash scripts/checksums.sh`.
