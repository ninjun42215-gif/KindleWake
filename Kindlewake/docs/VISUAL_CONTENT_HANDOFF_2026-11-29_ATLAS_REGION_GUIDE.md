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
