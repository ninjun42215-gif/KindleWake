# Visual and UX handoff — Chronicle of Houses section iconography

**Date:** 29 November 2026  
**Repository:** ninjun42215-gif/KindleWake  
**Project root:** `Kindlewake/`  
**Branch:** `art/chronicle-house-section-iconography-2026-11-29`  
**Base:** `main` at `13f66ec19476c9af5ed2b5c81af95e4d8a026876`  
**Implementation commit:** `b9425ffb50223b07fb62fc696b6f6c334eda0627`  
**Runtime:** Godot 4.2.2, GL Compatibility, Android, offline-first

## Delivered

- Added `assets/art/ui/chronicle_section_icons.svg`: original twelve-cell vector atlas for family, child, marriage, traits, succession, education, adoption, council, claims, diplomacy, domains and passage of years.
- Integrated each cell into the matching section heading in `scripts/ui/chronicle_house_scene.gd`; the first cell is also used as the screen's family-record seal.
- Reused the existing `PremiumUITheme` palette and button styling for all 15 OptionButtons, all four LineEdits, the two SpinBoxes and generated action/member buttons.
- Added compact spacing and smaller heading/section typography when the viewport is narrower than 900 logical pixels or shorter than 560 logical pixels. This covers portrait and narrow-landscape phone viewports while preserving the larger desktop treatment.
- Set decorative icon/label controls to ignore mouse input so the scroll container retains touch-drag handling.
- Added per-asset provenance, a standard-library Python validator and a read-only pull-request workflow for atlas geometry, section mapping and responsive-style invariants.

## Scope and preservation

The change is presentation-only. It does not modify Chronicle unlock gates, family records, titles, succession, education, adoption, household council, diplomacy, domain rules, year advancement, campaign story, save data/schema, game version or Android permissions.

No current open pull request changes `chronicle_house_scene.gd`. PR #166 changes Chronicle core normalization and tests; PR #44 changes Chronicle core state and tests; PR #182 changes realm administration. This visual branch stays isolated from those files.

The shared `CREDITS.md`, `data/asset_provenance.json` and `data/asset_manifest.md` are intentionally untouched because the active protagonist/portrait PR #157 owns those shared inventory files. The new atlas has a dedicated provenance record here; reconcile it into the central ledger when that ownership conflict is resolved.

## Asset and performance budget

- SVG: 384 × 32 source pixels; twelve 32 × 32 vector cells.
- Display size: 22–26 logical pixels per section; 36–44 pixels for the header seal.
- Uncompressed RGBA8 base-raster estimate: 49,152 bytes / 48 KiB before mipmaps and driver overhead.
- One preloaded texture; region rendering only. No per-frame work, shader, external font, external image, embedded raster, network resource or new dependency.
- This is a source-size planning estimate. Actual Godot import dimensions, GPU residency and Android frame pacing are not yet measured.

## Validation and outstanding review

- A dedicated Python validator checks SVG dimensions, the twelve ordered cell IDs, self-contained vector geometry, the one-to-one section mapping, atlas region math and mobile theme hooks.
- `.github/workflows/chronicle-house-art-validation.yml` runs that validator on pull requests touching this tranche.
- The normal Android build workflow should also run on the PR and provide Godot import, scene smoke, strict regression tests and APK export evidence for its exact head.
- No Godot editor screenshot, live Chronicle save walkthrough, portrait/narrow-landscape visual inspection or physical Android device test is claimed in this handoff.
- Main's current Android workflow still uses the AOSP ATD / forced SwiftShader path known to produce shader-uniform errors and blank screenshots. PR #164 contains the separate API 35 Google APIs / OCR QA path, but remains unmerged. Do not treat process-liveness or APK export as visual approval.
- Physical-device touch scrolling, popup/dropdown behavior, keyboard focus, memory and frame pacing remain outstanding.

## Next actions

1. Review the exact-head Python validation and Android build checks after the PR is opened.
2. Inspect Chronicle House in Godot at 1280×720, 952×440 and 440×952 logical viewports; confirm long section headings wrap without clipping and every picker remains usable.
3. Walk through the actual unlocked Chronicle screen with a test founder save and confirm all twelve headings, scroll behavior, picker taps and save actions.
4. Reconcile the new asset into the central provenance ledger after PR #157 releases ownership of the shared inventory files.
5. Keep this PR draft until editor screenshots and phone-scale interaction review are complete.

## Safety

The branch is a reviewable visual/UX candidate. Do not merge automatically, force-push, alter repository settings, modify user saves or publish a production APK.


## Exact-head CI evidence — 29 November 2026

These checks ran against PR head `fba57e8ab40bea9a16478efd566fecb398c20b75`:

- [Project Health Audit #46235684002](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46235684031) — passed.
- [Workflow YAML Lint #46235684023](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46235684031) — passed.
- [Version Sync #46235683988](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46235684031) — passed.
- [Chronicle House Art Validation #46235684036](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46235684031) — passed. The validator confirmed all twelve vector cells and all twelve runtime section mappings.
- [Build Android APK #46235684031](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46235684031) — **overall workflow failed only at the legacy emulator process-survival check**. Earlier stages passed: Godot 4.2.2 import, 20/20 scene smoke, 1,009 core checks / 0 failures, campaign lifecycle, merchant UI, title/creator UI, Act V, campaign continuity (70/0), Chronicle dynasty (39/0), Chronicle family development (19/0), balance report, APK export and artifact upload.

### Android artifact and renderer diagnosis

- [APK artifact #15300480247](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46235684031/artifacts/15300480247): ZIP size 65,305,922 bytes; ZIP SHA-256 `a24dc99ab44e40ea127b10dfa3b6b5ac4fea4496db952f4ff7447b56b508a54a`.
- Extracted APK: 65,861,189 bytes; SHA-256 `d8b5197eb3c3b5df8c7e6a6e061a426ea29f05e46277224696b106ba96c8737c`. Build summary reports a valid CI/test signature, `arm64-v8a`, `armeabi-v7a`, `x86_64`, and no requested Android permissions.
- [Test-log artifact #15300470545](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46235684031/artifacts/15300470545): 81,051 bytes; ZIP SHA-256 `977da1c0be48aa9b5f9664eb464610941deaa136a42110099b63eca120c480f5`.
- The emulator installed the APK and `am start` returned `Status: ok`, but the app process was gone at the 30-second survival check. The captured 1368×632 emulator screenshot is fully black.
- Logcat contains one global shader-variable buffer warning above the emulator's 16,384-byte limit and four `SceneShaderGLES3` program-link failures because fragment uniforms exceed `GL_MAX_FRAGMENT_UNIFORM_VECTORS (261)`. No Java fatal exception, native fatal signal, GDScript `SCRIPT ERROR` or parse error was captured.
- This reproduces the known main-branch AOSP ATD / forced SwiftShader renderer failure. The new Chronicle UI adds no shader, global uniform or custom rendering code; there is no evidence that this change caused the failure.
- PR #164 contains the separate API 35 Google APIs / default-GPU / OCR emulator path, but it remains a separate unmerged QA branch. Do not treat APK export or process-liveness alone as visual approval.

The screenshot is CI evidence for the legacy emulator failure, not a Chronicle House screenshot. The Chronicle House screen remains unverified in the editor and on physical Android hardware.
