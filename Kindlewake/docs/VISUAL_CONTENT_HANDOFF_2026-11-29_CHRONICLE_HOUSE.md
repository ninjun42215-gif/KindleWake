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
