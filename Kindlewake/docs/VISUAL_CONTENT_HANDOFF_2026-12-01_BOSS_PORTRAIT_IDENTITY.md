# Visual-content handoff — named boss portrait identity

**Date:** 1 December 2026  
**Repository:** https://github.com/ninjun42215-gif/KindleWake  
**Project:** `Kindlewake/` · Godot 4.2.2 · GL Compatibility · Android · offline-first  
**Visual branch:** `art/boss-portrait-timeline-identity-2026-12-01`  
**Parent PR:** [#183 — terrain-specific battlefield surface details](https://github.com/ninjun42215-gif/KindleWake/pull/183)  
**Parent branch:** `art/battlefield-surface-atlas-2026-11-26`  
**Parent SHA:** `c1acdd413b58dd986e710074847b65efba6a3f78`  
**Implementation/test head:** `a64a6c568a98194f0b55403769d4fa5f1e080929`

## Repository inspection and coordination

- Confirmed `main` remains at `13f66ec19476c9af5ed2b5c81af95e4d8a026876`.
- Inspected open visual PRs #157, #161, #162, #167, #169, #171, #173, #175, #176, #180, #181, #183, #185, #186, #188, #189, #190 and #192, plus Android QA PR #164.
- Inspected `ART_ASSET_PIPELINE.md`, `asset_manifest.md`, `asset_provenance.json`, `PREMIUM_PRODUCTION_BIBLE.md`, portrait resolver, battle scene, battle-unit model, named character data, nine boss encounter files, project settings and Godot scene/test structure.
- This branch is intentionally stacked on #183, which itself depends on #171 because both parent visual PRs own `battle_scene.gd`. This child starts from the exact #183 head so the timeline integration is based on its current VFX/surface changes rather than creating a conflicting main-based edit.
- The shared portrait pipeline/provenance files changed by #157 and companion portrait files owned by #161/#162 were not modified. The enemy roster atlas owned by #180 was not modified.

## Delivered

Eight original 384×384 SVG boss portraits:

1. `boss_hollow_hart.svg` — antlered heartwood guardian, amber eyes, bark and moss.
2. `boss_drowned_crown.svg` — Admiral Veyr, salt-weathered face, wave crown, sea-glass and naval coat.
3. `boss_ash_regent.svg` — Kharzug, broad ash ogre, broken iron crest, ember fissures and tusks.
4. `boss_pale_matriarch.svg` — veiled grave-weaver, bone crown and spindle.
5. `boss_briar_sovereign.svg` — bark colossus, thorn crown, moss mantle and seed-heart.
6. `boss_star_eater.svg` — astral construct, constellation mask and orbit geometry.
7. `boss_last_cantor.svg` — memory-bound duelist, silver hair and ceremonial half-mask.
8. `ash_bailiff.svg` — stern warrant enforcer, dark mantle, iron collar and pale retired seal.

Hask Gravelteeth remains represented by the existing `hask_gravelteeth.svg`; the convoy-champion record now points to that same established identity. No duplicate Hask portrait was introduced.

## Runtime integration

- The seven regional bosses and Ash Bailiff receive explicit character-specific `portrait_id` values in `data/characters.json`.
- Added pure `scripts/ui/boss_portrait_resolver.gd`. It has an explicit allowlist for the eight new boss identities plus the Hask commander alias; unrelated enemy IDs and shared generic portraits are rejected.
- `battle_scene.gd` uses the resolver only for enemy commanders. The existing compact archetype-atlas fallback remains for ordinary enemies; player/companion portrait resolution is unchanged.
- The battle timeline retains its existing 58×58 logical portrait size and aspect-preserving presentation.
- Added regression coverage for all nine commander records, their texture dimensions, the Hask alias, rejection of generic enemy IDs, rejection of another character's shared portrait, and the battle timeline's resolver call.
- No combat stats, roster sprites, boss phases, maps, encounter rules, story/dialogue, save schema, player saves, project version or permissions changed.

## Asset provenance and performance

- All eight new files are original project-authored SVG geometry. No third-party packs, screenshots, fonts, linked images, raster embeds, scripts, filters or masks are included.
- Each SVG is 384×384 and uses basic paths, circles, ellipses, lines, polygons and gradients.
- Raw RGBA8 planning estimate: 384 × 384 × 4 = 576 KiB each; all eight resident would be about 4.5 MiB before mipmaps, import-cache effects or driver overhead. This is not measured VRAM.
- The dedicated provenance file is `assets/art/portraits/BOSS_PORTRAIT_SET_PROVENANCE.md`.
- `data/asset_provenance.json`, `data/asset_manifest.md` and `assets/art/CREDITS.md` were intentionally left untouched because #157 owns changes to those shared pipeline/provenance files. Reconcile the new portrait entry into the central manifest when the portrait parent is integrated.

## Exact-head verification

All results below target implementation/test head `a64a6c568a98194f0b55403769d4fa5f1e080929`:

- [Visual Content Validation #46596386273](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46596386273) — **passed**.
  - Godot 4.2.2 headless editor import and SVG asset import — passed.
  - Scene smoke — **20 scenes loaded, 0 failures**.
  - Strict `tests/run_tests.gd` — **1,101 checks, 0 failures**.
  - All nine commander portrait cases loaded and matched their approved source canvas dimensions.
  - Existing battlefield atlas source validation — passed.
- [Workflow YAML Lint #46596386262](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46596386262) — **passed**.

The first test attempts exposed two test-harness issues (preloading the full battle scene from a standalone SceneTree test and a duplicate local variable name). Those were corrected by extracting a pure resolver and isolating the test variable. The successful results above are from the corrected exact head, not the failed attempts.

## Remaining human QA

- Open the Godot editor and inspect all eight new portraits at native scale and in the 58×58 battle timeline.
- Check crop, contrast and silhouette legibility on 16:9 and narrow-phone layouts.
- Confirm Android import/rendering, actual texture residency and frame pacing on a physical handset.
- No Android APK build, emulator screenshot or physical-device verification is claimed by this visual-content workflow.

## Disposition

Keep the child PR draft and merge only after parent #183 and its parent #171 have been reviewed/integrated. Do not merge this branch directly to main. No force-push, branch deletion, user-work overwrite, story/data removal or third-party asset import occurred.
