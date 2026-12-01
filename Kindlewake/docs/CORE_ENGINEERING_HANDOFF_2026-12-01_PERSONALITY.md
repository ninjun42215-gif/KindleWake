# Core Engineering Handoff — 2026-12-01
## Character personality save normalization

Repository: https://github.com/ninjun42215-gif/KindleWake  
Project: `Kindlewake/`  
Engine: Godot 4.2.2  
Default branch at start of work: `main`  
Main SHA at start of work: `13f66ec19476c9af5ed2b5c81af95e4d8a026876`

## Dependency and scope

This is a focused child PR stacked on [PR #168 — Guard optional character appearance during save restoration](https://github.com/ninjun42215-gif/KindleWake/pull/168). The parent branch already provides a standalone character-persistence regression runner, so this increment extends that suite rather than changing the shared strict test runner or Android workflow.

- Parent branch: `fix/character-sheet-appearance-save-guard-2026-11-20`
- Parent head at branch creation: `e33a591ba5e08a9802499e9e5979d81ea990c0cc`
- Child branch: `fix/personality-save-normalization-2026-12-01`
- New PR: [#193 — Normalize malformed personality data during character restore](https://github.com/ninjun42215-gif/KindleWake/pull/193)

## Problem

CharacterSheet restoration previously converted saved personality stress and behavior evidence directly to integers. The campaign validator permits numeric floats in these fields and checks their ranges using integer conversion. Non-finite values such as NaN or infinity, fractional counters, malformed evidence IDs and oversized histories could therefore be accepted or silently converted during restoration.

The runtime personality rules already define bounded histories and evidence counters:
- Stress: 0–100.
- Behavior evidence: 0–1000.
- Memory history: 40.
- Seen evidence IDs: 128.

## Implementation

- Added `PersonalitySystem.normalize_state()` and bounded-value helpers.
- Non-finite stress/counters fall back safely before integer conversion.
- Finite legacy numeric values retain the existing truncation/clamp behavior.
- Behavior counters are constrained to the existing evidence cap; invalid counter types are discarded.
- Seen evidence is filtered, deduplicated and bounded to the existing 128-entry limit.
- Memory records are dictionary-checked and trimmed to the existing 40-entry cap.
- Unknown personality metadata is preserved; malformed ambition data falls back to an empty dictionary.
- `CharacterSheet.from_dict()` now normalizes the personality block before assigning runtime fields.
- Existing appearance compatibility behavior from parent PR #168 remains unchanged.

## Compatibility and preservation

- No save schema/version change, migration or payload rewrite.
- No story, quest, class, combat, rune, equipment or authored character definitions changed.
- Valid personality counters, memories, evidence IDs and ambition records are preserved.
- No player save files were read or modified.
- No visual, QA-owned Android workflow, release permission or repository setting changed.

## Changed files

1. `Kindlewake/scripts/core/personality_system.gd`
2. `Kindlewake/scripts/core/character_sheet.gd`
3. `Kindlewake/tests/test_character_sheet_persistence.gd`
4. This dated handoff.

## Regression coverage

The existing character persistence test is extended with checks for:
- Valid personality data preservation.
- NaN and positive/negative infinity handling.
- Stress bounds.
- The 40-memory cap.
- Behavior evidence limits and malformed counters.
- Seen-evidence deduplication and invalid-entry filtering.
- Malformed top-level personality fallback.

The test remains registered by the parent branch's existing `tools/build_apk.py` runner.

## Verification status

No new CI result is claimed yet. Exact-head Project Health, Workflow YAML Lint, Version Sync and Android Build workflows must complete on the new child PR head. Android emulator screenshot/OCR and renderer diagnostics remain QA-owned; a headless pass or APK export is not physical-device certification.

## Known risks

- This change is stacked on PR #168; review/merge order must preserve the parent dependency.
- The campaign payload validator remains unchanged. This increment provides defensive normalization at CharacterSheet restoration rather than changing campaign acceptance policy.
- Physical Android device QA remains outstanding.

## CI routing note

The child PR was temporarily targeted at `main` to invoke the repository's default PR workflows. Workflow YAML Lint run #3495 passed on the initial implementation/test head `628c9c7068c5c6d402136ca51da65b050e609868`; this is not a full gameplay or Android test result. Restore the intended stacked base `fix/character-sheet-appearance-save-guard-2026-11-20` after any exact-head checks. Do not merge this child independently of PR #168.
