# Visual & Content QA Handoff — Dungeon/Architecture Regression Alignment

Date: 2026-12-21

## Scope

Updated the two regional architecture source assertions in `Kindlewake/tests/run_tests.gd` on the existing dungeon visual branch. The seeded renderer uses `architecture_h`; the older checks still searched for the pre-seeding `h` expression.

## Change

Commit: `83460f014ca25988734bb378544d8ef2795bfc43`

- Roof variant assertion now expects `mini(3, int(architecture_h * 4.0))`.
- Facade variant assertion now expects `mini(7, int(architecture_h * 8.0))`.
- No renderer, palette, map, gameplay, save, story, lore, asset or import files changed.
- The two expected expressions were checked against the existing architecture QA correction in PR #212 before applying the narrow change.

## Validation

The change triggers the existing `Dungeon Environment Art Validation` workflow on this branch. At handoff time, no new exact-head Godot result is claimed. Review the run for commit `83460f014ca25988734bb378544d8ef2795bfc43`.

The workflow performs Godot 4.2.2 version verification, clean editor import and the strict `tests/run_tests.gd` suite.

## Remaining visual/device acceptance

- Inspect all ten dungeon maps in the Godot editor/runtime.
- Capture landscape, portrait and compact-phone screenshots.
- Walk entry/exit and interact with doors, mechanisms, treasure and boss triggers.
- Measure Android frame pacing and memory on a supported device.
- Keep the GLES3/SwiftShader startup issue tracked separately in issue #211.

No third-party asset pack was added. Dungeon art remains original procedural Godot drawing. Main was not modified; no merge or force-push was performed.
