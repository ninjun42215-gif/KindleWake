# Visual Content Handoff — Premium Launcher Icon

**Date:** 29 November 2026  
**Repository:** https://github.com/ninjun42215-gif/KindleWake  
**Project root:** `Kindlewake/`  
**Branch:** `art/premium-launcher-icon-2026-11-29`  
**Base main:** `13f66ec19476c9af5ed2b5c81af95e4d8a026876`  
**Runtime target:** Godot 4.2.2 · GL Compatibility · Android

## Repository inspection

- Confirmed default branch `main` is at `13f66ec19476c9af5ed2b5c81af95e4d8a026876`.
- Inspected 49 open pull requests and 18 active `art/*` branches. PR #188 is the newest visual/UX work and owns Chronicle House UI; this tranche does not touch its files.
- Inspected `ART_ASSET_PIPELINE.md`, `assets/art/CREDITS.md`, `data/asset_provenance.json`, `project.godot`, `export_presets.cfg`, the Chronicle House scene, and the existing title, portrait, settlement and battlefield visual PR scopes.
- The current launcher mark was a flat flaming sword. Android exports use separate main, adaptive foreground and adaptive background icon paths.

## Delivered

- Added an original flaming-sword emblem with a sevenfold brass halo, steel blade, warm flame, leather grip and deep blue-green field.
- Added dedicated 512px project icon, 192px Android legacy icon, and 432px adaptive foreground/background SVG resources.
- Updated `project.godot` and Android `export_presets.cfg` to reference the new artwork. The previous PNG assets remain in the repository as historical fallbacks; no files were deleted.
- Added per-asset provenance and a standard-library validator plus a read-only pull-request workflow.

## Exact implementation refs

- Main project icon and legacy launcher artwork: `c742ac9d9db634f04a5a07bfea79870674e67756`, `9b278748f6f33644c46685a6396fd3dae177cbbb`.
- Adaptive foreground/background: `dab96629dc07b186e1979bc50599fd9dcdaf079d`, `fc9d2e861c64a4c13c2e2fb78b7a93de7909db5c`.
- Provenance and validator: `bf247a91128fffa96dd8cdf0b6f4adb45c1e3537`, `a90c5334f46df8408a03f919e4ff15c88cd48a8a`.
- Android project/export references: `f5ab21cff00c73a9c1f58f61e70d9ac0b4962068`, `1cd5f569b2f0bd3933a4739a6084bba602728f54`.

## Asset/performance budget

- SVG only; four self-contained files, no external references, embedded raster, fonts, filters, scripts or new runtime nodes.
- Source dimensions: 512×512, 192×192, 432×432, 432×432.
- Worst-case RGBA8 base-raster estimates: 1 MiB, 144 KiB and 729 KiB per adaptive layer. These are planning figures, not measured Godot import or device VRAM.
- Launcher images are export metadata; no gameplay scene loads these files as runtime textures.
- Android adaptive foreground scales the emblem to 64% and centers it to respect the central mask-safe area.

## Verification

- The Python validator checks all four SVG dimensions, viewBoxes, file-size budgets, forbidden SVG elements/external resources, and the exact Godot/export-preset references.
- Run: `python3 Kindlewake/tools/validate_launcher_icons.py`.
- Godot 4.2.2 import, Android export and emulator screenshot verification are pending until exact-head GitHub Actions complete.
- No physical Android handset test or launcher-mask review is claimed yet.

## Preservation and coordination

- No story, lore, characters, gameplay rules, saves, save schema, project version, package ID, permissions or Android version code changed.
- Existing title-screen illustration and crest PRs #175/#181, Chronicle UI PR #188, portrait PR #157 and central asset ledger ownership were not modified.
- The new icon has its own provenance record. Central credits/asset ledger reconciliation is deferred while PR #157 owns shared inventory files.
- Keep this PR draft until Godot import, Android export and device launcher review are complete. Do not merge, force-push, or publish a production APK.
