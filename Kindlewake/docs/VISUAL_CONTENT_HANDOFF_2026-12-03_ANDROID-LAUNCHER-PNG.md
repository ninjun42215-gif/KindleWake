# KindleWake visual handoff — Android launcher PNG compatibility (2026-12-03)

## Repository inspection

- Canonical repository: https://github.com/ninjun42215-gif/KindleWake
- Default branch: main
- Main observed during this run: 13f66ec19476c9af5ed2b5c81af95e4d8a026876
- Engine target: Godot 4.2.2, GL Compatibility, Android
- Existing launcher artwork PR: #189, branch art/premium-launcher-icon-2026-11-29, head 1b801de43f9e4944711a3993ff2020f9df1efbda
- New follow-up branch: art/android-launcher-png-export-compat-2026-12-03

## Verified blocker

The exact PR #189 Android build run 46238083462 completed with failure. The log for job 141268476994 shows that:
- the icon generator step completed;
- the strict Android builder stopped during offline preflight;
- all three Android launcher preset entries pointed to SVG files;
- the builder explicitly requires PNG resources for main_192x192, adaptive_foreground_432x432 and adaptive_background_432x432;
- Godot import, tests, APK export and emulator launch were skipped after this preflight failure.

This is a deterministic export-preset format mismatch, not an Android renderer or game-runtime failure.

## Changes in this follow-up

1. Android export preset now points to the PNG files actually emitted by tools/make_icon.py:
   - assets/icons/icon_main_192.png
   - assets/icons/icon_fg_432.png
   - assets/icons/icon_bg_432.png
2. The editable SVGs remain the authoritative source artwork; project.godot continues to reference icon.svg.
3. The launcher validator now checks all four SVG source dimensions, external-resource restrictions, generated PNG signatures/IHDR dimensions, per-file size budgets and exact preset references.
4. Launcher validation workflow now installs a pinned Pillow version, runs the existing deterministic icon generator and validates the resulting PNG files.
5. Provenance notes explain the SVG-source/PNG-export split and distinguish decoded RGBA8 planning estimates from measured device memory.

## Asset provenance and budget

All launcher artwork is original KindleWake-authored SVG geometry. No third-party packs, embedded images, fonts, remote resources, scripts, filters or new runtime dependencies were added. Pillow 13.0.0 is used only by CI/build tooling. PNGs are launcher/export metadata and are not loaded into gameplay scenes.

Expected raster sizes: 512x512 project icon, 192x192 legacy launcher icon, and two 432x432 adaptive layers. Validator rejects any generated PNG larger than 2 MB. RGBA8 memory figures are estimates, not measured Android residency.

## Preservation

No game version, Android version code, package ID, permissions, save schema, gameplay, story, data or player saves changed. Existing PNGs are regenerated from the approved SVG source by the already-existing tools/make_icon.py. No user work or main branch content was overwritten.

## Verification status

- Confirmed the failure cause from the exact PR #189 Android workflow job log.
- Updated preset, validator, workflow and provenance on a child branch stacked on PR #189.
- No Godot import, APK export, emulator screenshot or physical-device result is claimed for this child head yet. Its PR is intentionally based on the parent icon branch to preserve review order; the parent Android workflow must be rerun on the combined tree after this fix is reviewed.
- Required next checks: Launcher Icon Validation, Godot 4.2.2 import, strict test suite, Android APK export, emulator launcher screenshot and physical Android launcher-mask review.

## Review order

Review #189 artwork first, then this compatibility follow-up. Do not merge this child independently of its parent. No merge, force-push, release publication or repository-setting change was performed.
