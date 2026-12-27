# Visual & Content Handoff — Dungeon Floor Identity

Date: 2026-12-14

## Summary

Add the first dedicated runtime visual treatment for all ten authored dungeon maps. The existing dungeon maps used the generic fallback ground color, which was the same green field treatment used by outdoor maps. This made enclosed ruins, crypts, wrecks and storm chambers read too much like open grass maps.

The new treatment gives each dungeon its own restrained material palette and deterministic 48px floor wear while retaining the existing map geometry and interactions.

## Runtime integration

- Added `scripts/ui/dungeon_environment_style.gd`, a pure `RefCounted` palette helper.
- Integrated the helper into `scripts/ui/location_scene.gd`.
- Dungeon `.` and `E` floor tiles now render as map-specific stone, earth or weathered timber rather than grass.
- Existing stone wall atlas tiles receive a restrained dungeon-specific tint.
- Tile seams, edge highlights and occasional deterministic cracks are drawn with existing Godot CanvasItem primitives.
- No new raster/vector texture, shader, font, audio file, plugin, import dependency or third-party pack is added.
- Palette selection is keyed by the existing stable dungeon map ID. Cell wear is deterministic across revisits.

## Authored dungeon palette coverage

- `dungeon_hollowroot`: moss-dark root-stone.
- `dungeon_bell`: muted woodland stone.
- `dungeon_catacombs`: cold blue-grey burial stone.
- `dungeon_tideglass`: damp sea-green stone.
- `dungeon_northstar_wreck`: weathered ship timber.
- `dungeon_sunken_tollhouse`: flooded slate.
- `dungeon_wardens_barrow`: ochre burial stone.
- `dungeon_ashen_granary`: soot-dark masonry.
- `dungeon_wreck_kings_hold`: blackened hull timber.
- `dungeon_stormwell`: storm-blue slate.

The palette does not invent new location lore, faction marks, rewards, enemy types or route links.

## Performance and compatibility

- Uses Godot 4.2-compatible GDScript and built-in Color/CanvasItem drawing.
- No persistent texture allocation or additional import payload.
- Palette dictionary is static and keyed by map ID.
- Tile variation is deterministic and does not use randomness or per-frame resource creation.
- Additional drawing is limited to visible dungeon floor tiles; occasional crack details are sparse.
- Actual Android GPU/frame-time and texture-residency measurements remain unverified.

## Regression coverage

Updated `tests/run_tests.gd` to assert:
- All ten current dungeon IDs have dedicated palettes.
- Dungeons remain independent of settlement-region palettes.
- Every dungeon floor palette is distinct.
- The LocalMap renderer calls the dungeon floor helper.

A focused workflow imports the clean Godot project before running the strict project regression suite. The workflow's exact-head result must be checked before claiming Godot validation.

## Branch and dependency

- Parent visual PR: [#169 — Regional settlement architecture](https://github.com/ninjun42215-gif/KindleWake/pull/169)
- Parent head at branch creation: `38f7ebeef8561563ce3348a479e4e0edfaa16a8f`
- Branch: `art/dungeon-floor-identity-2026-12-14`
- Intended PR base: `art/regional-settlement-architecture-style-2026-11-20`

Review this stacked visual branch only after its settlement-architecture parent is reconciled. Do not merge it directly to main as a standalone branch.

## Current CI status — 2026-12-14

- [Workflow YAML Lint #49230051594](https://github.com/ninjun42215-gif/KindleWake/actions/runs/49230051594): passed. All workflow YAML and the repository's handoff safety checks completed.
- No Godot 4.2.2 run is currently associated with the latest dungeon-art head. The custom workflow file is present and YAML-valid, but its exact-head execution has not been observed in the available Actions run listing.
- The local execution environment has no Godot executable. Do not claim GDScript import or the full strict test suite passed until GitHub Actions executes the new workflow against the current branch head.

## Remaining visual QA

- Godot editor screenshots for all ten dungeons at 1280×720, 720×1280 and 360×640.
- Verify map-specific floor identity and readability beside boss, treasure and mechanism markers.
- Walk through each dungeon entry, interaction and exit in the running game.
- Physical Android touch, frame-pacing and renderer QA.
- Inspect final visual contrast on actual device hardware.

No editor screenshot or physical-device verification is claimed in this handoff.
