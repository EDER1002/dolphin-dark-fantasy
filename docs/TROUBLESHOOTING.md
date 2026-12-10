# Troubleshooting

- Missing Qt development files: install the listed Arch dependencies via a full upgrade.
- No theme or background: launch from a terminal; look for `[DFE] style initialized; art: true` and `[DFE] file-view artwork active`. A running Dolphin instance or a changed runtime class can affect the result. Close only the relevant windows and retry. Do not kill all Dolphin processes or force global style settings.
- Image cropped: the default is cover fit; see CUSTOMIZATION.md.
- Konsole missing: hide the terminal pane with F4, if enabled. Konsole is optional.
- Icon unchanged in launcher: check the desktop entry's Icon path. Window/taskbar identity may remain Dolphin's original identity.
- Crash or unreadable content: close the themed window and use normal Dolphin. Try `DFE_NO_ART=1` for diagnosis. Report the versions and relevant logs with private paths redacted.
