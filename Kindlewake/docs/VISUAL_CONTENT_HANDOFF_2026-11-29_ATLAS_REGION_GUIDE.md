# Visual-content handoff — 29 November 2026: seven-continent regional field guide

## Summary

Added a scrollable regional field guide to the campaign-scale atlas. Selecting any of the seven continents now exposes its authored regions as compact dossiers, each with an original biome mark, biome description, regional hub, settlements, dungeons and named route connections.

This turns the existing 31-region world catalogue into readable, browsable in-game content without inventing map coordinates, travel gates, unlocks or new lore.

## Repository and branch coordination

- Repository: `ninjun42215-gif/KindleWake`
- Canonical project: `Kindlewake/`
- Runtime: Godot 4.2.2, GL Compatibility, offline-first Android project
- Main baseline: `13f66ec19476c9af5ed2b5c81af95e4d8a026876`
- Parent visual PR: [#176 — Cartographic framing and compass](https://github.com/ninjun42215-gif/KindleWake/pull/176)
- Parent branch: `art/cartographic-world-atlas-details-2026-11-23`
- Parent branch head at child creation: `914abbc32dd8f43c9c2d61e181e86d7800bae0b3`
- Child branch: `art/atlas-region-field-guide-2026-11-29`
- Child PR: [#190 — Add data-driven regional field guide to the seven-continent atlas](https://github.com/ninjun42215-gif/KindleWake/pull/190).
- Initial implementation commit: `2e2ef0192e4ce935767cd6b958b8e24118eda31e`.
- Use PR #190 metadata for the current branch head; later commits are handoff-only updates.

This is intentionally stacked on #176 because it extends the same campaign atlas layout. Review/integrate the child only after #176 is reconciled. It does not target main directly.

## Delivered runtime integration

- New `assets/art/atlas/region_biome_marks.svg`: original 704 × 64 SVG atlas with eleven 64 × 64 biome symbols.
- New `scripts/ui/atlas_region_guide.gd`: data-driven region dossier builder with explicit stable-ID-to-cell mapping for all 31 current regions.
- Updated `scripts/ui/global_atlas.gd`: attaches the guide inside the existing side-panel ScrollContainer and refreshes it whenever the selected continent changes.
- Updated `tests/scene_smoke_test.gd`: validates seven continents, all 31 region mappings, route-name resolution, runtime guide integration, card counts and input transparency.
- Added per-asset provenance and this handoff.

The card content is read from the existing `data/continents.json` records:
- region name and biome;
- hub;
- settlement/town list;
- dungeon list;
- connection list.

Links to another authored region resolve to its display name. Existing transport IDs such as `eldrimar_by_ship` remain readable labels (for example, “Eldrimar by ship”).

## Preservation

- No continent, region, town, dungeon, route, map polygon, travel model, unlock flag, story, lore, faction, diplomacy, encounter, save field, save schema, game version or Android permission was changed.
- No region coordinate or route topology was invented.
- No interaction or travel action was added to the cards.
- Existing travel buttons, diplomacy ledger, continent selection and map drawing remain owned by `global_atlas.gd`.
- No changes to portrait, equipment, rune, settlement, battlefield, Chronicle, launcher-icon or core-engineering files outside the explicit parent atlas dependency.

## Visual and mobile behavior

- The existing side-panel ScrollContainer owns vertical scrolling.
- The new guide and all card decorations are input-transparent; they cannot consume taps or touch-drag gestures.
- Cards use compact typography, a 42 px framed biome medallion and wrapped text.
- Only the selected continent's 4–7 region cards are instantiated; there is no per-frame work or animation.
- One shared atlas texture is preloaded. Each icon is a lightweight AtlasTexture region.
- The 176 KiB RGBA8 figure is a base-raster estimate only. Actual Godot import size, mipmap cost, VRAM residency and device frame pacing are not measured.

## Asset provenance

All eleven marks are original project-authored vector geometry. No third-party packs, unclear-rights archives, external fonts, images, scripts, filters or embedded raster content were imported. The new marks are descriptive biome/navigation motifs, not canonical faction heraldry.

See `assets/art/atlas/REGION_BIOME_MARKS_PROVENANCE.md`.

## Verification status

The updated headless scene smoke test now checks:
- seven continent records and 31 unique region IDs;
- every region maps to a valid atlas cell (0–10);
- internal region links resolve to authored names;
- transport links remain readable;
- the actual GlobalAtlas scene builds a RegionGuide for each continent;
- card counts match authored region counts;
- the guide and cards remain input-transparent.

**Not yet verified in this environment:** Godot 4.2.2 import, headless GDScript execution, editor screenshots, Android rendering, physical-device touch scrolling, texture residency and frame pacing. This child is stacked on #176, so workflows filtered to PRs targeting main may not run until the parent is integrated or the child is explicitly rebased/retargeted. Do not reuse prior-head APKs or claim visual/device approval.

## Next production priorities

1. Capture all seven continent dossier panels at portrait and landscape phone sizes.
2. Extend the same authored regional identity into playable town/dungeon environment kits only when their map slices are ready.
3. Give boss arenas distinct regional materials and silhouettes.
4. Continue character-specific portrait-to-sprite matching without generic face reuse.
5. Complete Android renderer QA using the Google APIs/default-GPU and OCR safeguards in PR #164; then verify physical Android scrolling and frame pacing.

## Safety

Keep the child PR draft and unmerged pending exact-head Godot verification and editor/mobile review. No merge, force-push, branch deletion, main write, repository-setting change or release publication is part of this work.


## 30 November 2026 — mobile dossier hierarchy and continent brief

A follow-up UX pass refines the existing regional field guide without introducing another art pack or changing authored world data.

### Delivered

- Rebuilt each regional card with a numbered region eyebrow, stronger name/biome hierarchy, 44 × 44 biome medallion, highlighted regional-hub strip and separately headed settlement, dungeon and connection groups.
- Raised compact/mobile list text from 10–11 px to 12 px and desktop list text to 13 px; region names now use 15 px compact / 17 px desktop.
- Added a collapsed-by-default **CONTINENT BRIEF** disclosure inside the existing atlas ScrollContainer. It reveals the already-authored climate, ruling power, current conflict and campaign thread for the selected continent.
- The disclosure uses a 42 px minimum touch target and a pass-through mouse filter: it responds to taps while allowing unhandled drag gestures to propagate toward the existing ScrollContainer. All card/brief decoration remains input-transparent.
- No new image, font, audio, shader, plugin, third-party asset, or import setting was added. The existing 704 × 64 biome SVG remains the only atlas texture loaded by this guide.

### Preservation

No continent/region records, route links, map coordinates, unlock flags, campaign/story text, diplomacy, travel action, encounter rule, save data, schema, project version, Android package or permissions changed. The brief text is read verbatim from the selected continent's existing `climate`, `ruling_power`, `conflict` and `campaign_hook` fields; no lore was invented.

### Regression coverage

The scene-smoke test now verifies:
- all seven continents have complete source fields for the brief;
- all 31 unique region IDs still map to valid biome cells;
- each selected continent builds the expected card count;
- the brief displays exact authored text for all four fields;
- the brief starts collapsed and opens/closes through its one-button handler;
- the disclosure button has a 42 px touch target and uses pass-through input while decorative containers ignore it;
- region cards remain input-transparent.

### Exact refs

- Parent branch: `art/cartographic-world-atlas-details-2026-11-23` at `914abbc32dd8f43c9c2d61e181e86d7800bae0b3`.
- Working branch / PR: `art/atlas-region-field-guide-2026-11-29` / [PR #190](https://github.com/ninjun42215-gif/KindleWake/pull/190).
- Pre-change child head: `d030c1c84eaab8b862b5d602e0ece439f7e65914`.
- UI implementation commit: `09b4a7d7f732b909136316c17e6001af67a9b398`.
- Regression-test commit: `bc63ab06d314ad35ba79434abe812152ba5f8b57`.
- Handoff: this file is included in the current PR head; use PR #190 metadata for the exact branch SHA.

### Verification status

The repository has no local Godot executable in this execution environment. Exact-head Godot 4.2.2 import, scene smoke, Android emulator screenshot/OCR and physical-device touch review must be performed by CI/editor/device. Do not claim runtime visual approval from static inspection alone. The asset itself is unchanged; its 176 KiB RGBA8 figure remains an estimate, not measured VRAM residency.


### Exact-head CI routing — 30 November 2026

PR #190 was temporarily retargeted to `main` after the UI/test commits so the repository's main-targeted Godot import, strict-test and Android workflows can evaluate the exact child head. This is a CI-only base-branch change: no merge, auto-merge, release, or main-branch write is authorized. Once exact-head runs are terminal and their artifacts are reviewed, restore the PR base to its intended parent branch `art/cartographic-world-atlas-details-2026-11-23` (PR #176).


### First exact-head build findings — 30 November 2026

The first main-targeted Android build (workflow run [#46370320505](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46370320505), run #1401) completed Godot 4.2.2 import and loaded all 20 scenes, then stopped in the headless scene-smoke stage before APK export or emulator launch.

- The route-label assertion exposed title-casing of every word in fallback transport labels. The formatter now uppercases only the first character, preserving sentence case (commit `5a821be675430d4c13725b7865ac162133850bec`).
- A second atlas integration assertion failed without identifying its exact branch. The scene-smoke test now reports the failing continent and specific control/data condition (commit `0444e6eb0b06db74569d91ce9506ba088db7db51`).
- No APK was exported by run #1401, and no Android emulator result is available from that run.
- The next exact-head run must pass the atlas smoke assertions before any visual/device claim is made.


### Deferred scene-tree verification adjustment — 30 November 2026

The second exact-head run passed region mapping, authored brief-field completeness and route-label tests, but the runtime integration check still failed before it could report a per-continent condition. The check was executing during `SceneTree._initialize`, before the dynamic GlobalAtlas controls were reliably ready.

The scene-smoke runner now defers the atlas integration pass until the active scene tree is available, and the portrait test instance sets top-left anchors before its 720 × 1280 size. Missing scene/guide creation now produces a specific diagnostic instead of only a generic failure. This is test-harness timing/layout correction; it does not change campaign runtime code.
