# KindleWake Core Engineering Handoff — 2026-12-05

## Live baseline
- Repository: https://github.com/ninjun42215-gif/KindleWake
- Main at branch creation: `13f66ec19476c9af5ed2b5c81af95e4d8a026876`
- Engine: Godot 4.2.2, GL Compatibility, Android
- Game/version code: 0.12.0 / 1200
- Save schema: 4; level cap: 250
- Branch: `fix/campaign-save-finite-number-validation-2026-12-05`

## Implemented
Campaign payload numeric validation previously accepted every Variant whose type was INT or FLOAT. A checksum-valid schema-4 campaign could therefore contain NaN or positive/negative infinity in `world_pos`, per-region `world_positions`, or numeric character-stat dictionaries. The validator would accept those values; `RegionSaveState.from_payload()` then converts coordinates into Vector2, allowing non-finite world positions into restored campaign state.

The shared `RegionSaveState._is_number()` predicate now accepts integers and only finite floats. Because numeric dictionaries and all existing numeric payload checks use this predicate, the guard also rejects non-finite base stats, enhancements, rewards, personality values and other validated numeric fields before campaign restore.

Four regression assertions were added to the existing campaign-restore validation suite:
- NaN in active world coordinates is rejected.
- Positive infinity in active world coordinates is rejected.
- Negative infinity in a saved regional coordinate is rejected.
- NaN in a character base-stat dictionary is rejected.

## Compatibility and scope
- No save schema/version bump, migration, payload rewrite or player-save access.
- Existing integer and finite floating-point values retain their current behavior.
- Older schema-4 saves that omit additive campaign fields retain existing defaults.
- No story, quest, combat, economy, asset, renderer, Android permission or release workflow changes.
- This validates finiteness only; it does not introduce new coordinate-range or numeric gameplay-balance limits.

## Changed files
- `Kindlewake/scripts/core/region_save_state.gd`
- `Kindlewake/tests/run_tests.gd`
- This handoff.

## Verification status
The patch is committed for review. No local Godot executable or Android device is available in this execution context. Exact-head GitHub Actions verification is required before treating the regression suite as passed. Do not claim Android rendering or physical-device validation from headless tests.

## Known release blockers
The QA handoff on PR #172 (Run 21) records that the legacy AOSP/SwiftShader emulator path has produced black screenshots and GLES3 fragment-uniform link errors. PR #164 owns the Android emulator/release verification workflow. The launcher PNG follow-up PR #198 also still requires an exact-head Godot export and APK verification. No APK or production release is produced by this change.

## Review boundaries
- Main remains unchanged.
- Do not merge, force-push, delete branches or alter repository settings.
- Review this focused validation change independently; it does not replace the existing empire-state validation PR #160.
