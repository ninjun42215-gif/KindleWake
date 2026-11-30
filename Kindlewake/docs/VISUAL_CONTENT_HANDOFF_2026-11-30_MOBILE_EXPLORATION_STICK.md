# Visual and UX handoff — precision mobile exploration stick

**Date:** 30 November 2026  
**Repository:** ninjun42215-gif/KindleWake  
**Project root:** `Kindlewake/`  
**Branch:** `art/precision-mobile-virtual-stick-2026-11-30`  
**Base:** `main` at `13f66ec19476c9af5ed2b5c81af95e4d8a026876`  
**Runtime:** Godot 4.2.2, GL Compatibility, Android, offline-first

## Repository inspection and scope

The current mainline exploration scene creates `VirtualStick` at the lower-left of the world HUD. `world_scene.gd` reads its `value` and sends the resulting vector through the existing terrain-aware movement routine. The stick script itself was not owned by the active visual/content PRs inspected for this run. The title, settlement, battlefield, atlas, Chronicle, portrait, audio and save-engineering files were left untouched.

## Delivered

- Retained the existing 156 × 156 logical-pixel control and the existing `vector_changed(value)` signal.
- Added a configurable 14% deadzone and linear remapping of the remaining travel. Tiny accidental touches now resolve to zero, while full-radius movement still reaches a normalized magnitude of one.
- Preserved single-finger ownership: a second finger cannot steal an active stick, and only the owning finger can release it.
- Preserved mouse drag support for desktop/editor testing.
- Replaced the plain ring with an original, procedural brass-and-ink control treatment: layered translucent base, nested rings, sixteen radial marks, center guide, movement vector and raised inset knob.
- Kept controller and keyboard input paths unchanged; this control still only supplies the touch vector already consumed by the world scene.

## Runtime and performance constraints

- Modified only `scripts/ui/virtual_stick.gd` at runtime.
- No scene, gameplay movement, speed multiplier, collision, encounter, save, input-map, or world data changes.
- No new texture, SVG, font, shader, node, timer, animation loop, plugin or third-party asset.
- Drawing remains in one Control's `_draw()`; redraws are requested only after input changes.
- The 156px touch target is preserved so the existing WorldScene anchors and safe-area layout do not shift.

## Regression coverage

Added `tests/virtual_stick_test.gd` with focused checks for:
- 156px hit-area preservation and input filtering.
- First-finger ownership and rejection of secondary fingers.
- Foreign drag/release isolation.
- Full right deflection and owning-finger release.
- Deadzone rejection, mid-travel remapping and radius clamping.
- Mouse drag/release fallback.
- Existing vector signal emission.

Added `.github/workflows/virtual-stick-validation.yml` to run the official Godot 4.2.2 import, all-scene smoke test, focused touch regression and strict project suite on the exact branch/PR head.

## Verification status

Source and test implementation are committed. The workflow must complete on the exact final PR head before claiming Godot import or regression success. This handoff does not claim editor screenshots, rendered Android joystick appearance, physical touch ergonomics, frame pacing, or physical-device QA.

Still required:
1. Exact-head Godot 4.2.2 import and all-scene smoke.
2. Exact-head focused virtual-stick test and strict regression suite.
3. Godot editor inspection at 1280×720, 720×1280 and 360×640.
4. Physical Android testing with one finger, multi-touch interruptions, edge drags, and long travel.
5. Confirm the visual ring remains legible over grass, forest, water and snow without obscuring nearby interaction prompts.

## Rights

All new visual treatment is original GDScript drawing code authored for KindleWake. No external image, font, sound, shader, asset pack or third-party source is used.
