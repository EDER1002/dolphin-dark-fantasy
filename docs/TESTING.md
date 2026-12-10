# Validation checklist

Automated: verify archive and file checksums, Bash syntax, Qt6 build, CTest offscreen smoke test. The smoke test exercises a simulated file view, palette, icon theme invariance and resize; it is not a real Dolphin test.

Manual release gate on Arch: install without root; open themed Dolphin; verify both diagnostics; verify original Dolphin still opens normally; navigate, search, select, rename, copy and move disposable files; test tabs, split view, details, context menus, resize and scrolling; check native icons and launcher; verify uninstallation removes only the themed version. Capture sanitized screenshots with the public artwork. Note versions and failures in the release notes. No manual validation of v0.1.2 is claimed yet.
