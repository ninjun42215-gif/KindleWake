# Visual & Content Handoff — Redwater Seed Store

Date: 2026-12-05

## Scope

Extend the regional interior dressing sequence with one focused, runtime-loaded interior: `redwater_storehouse` / **Redwater Seed Store**.

The former room used generic walkable grass for its entire floor and had a shelf ring that did not communicate a clear working storage layout. The revised room uses the existing LocalMap glyph vocabulary:

- Timber floor (`=`) across the walkable interior.
- A compact wall-side seed shelving run (`S`) with a central opening.
- Storage barrel (`U`) and crate (`C`) near the side wall.
- Clear central route from entry `[6, 8]` to Seed Warden at `[6, 5]` and the north shelving.
- Existing exit marker `1`, destination `redwater_granary`, spawn `[12, 4]`, NPC text and all map metadata are preserved.

No renderer changes, new textures, shaders, fonts, audio, third-party packs or licensing dependencies were introduced. This is actual data consumed by the existing LocalMap renderer, not an unused asset drop.

## Validation changes

The existing `regional_interior_content_test.gd` now includes `redwater_storehouse` in its authored-interior targets and checks for the seed-store glyph identity (`S`, `U`, `C`). Existing catalogue-wide LocalMap connectivity validation still runs for all maps. The workflow now triggers on this follow-up branch and on pull requests targeting its parent branch.

Expected existing test gates for every target remain: at least four furniture glyphs, at least 30 timber-floor cells, authored spots and an exit door.

## Preservation

Only the `rows` array for `redwater_storehouse` changes in `Kindlewake/data/locations.json`. Map ID, dimensions, entry, door destination/spawn, Seed Warden cell/name/dialogue, all other maps, story, quests, player data, save schema, game version, project settings and gameplay rules are unchanged.

Asset provenance was rechecked. This change uses only existing project-authored map glyphs and existing renderer behavior. No unverified/restricted asset packs were imported.

## Dependency and review order

This branch is intentionally stacked on PR #199:

- Parent PR: https://github.com/ninjun42215-gif/KindleWake/pull/199
- Parent head used: `c2b01a684e3183f1f1d719a52eac19e135334cb2`
- Follow-up branch: `art/redwater-seed-store-interior-2026-12-05`

Review/integrate the parent interior-dressing chain before this follow-up. Do not merge directly to main or skip the dependency.

## Remaining QA

The workflow must complete on the exact final head. Still required after engine validation: Godot editor screenshots at landscape and compact phone resolutions, visual confirmation that the storage shelves/barrel/crate read clearly at the 48px tile scale, room entry/exit walkthrough, and physical Android touch/frame-pacing review. No editor screenshot, emulator visual approval or physical-device test is claimed in this handoff.
