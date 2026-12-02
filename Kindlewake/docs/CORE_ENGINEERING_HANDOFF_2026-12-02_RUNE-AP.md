# Core Engineering Handoff — 2026-12-02 Rune AP restore integrity

**Repository:** https://github.com/ninjun42215-gif/KindleWake  
**Project:** `Kindlewake/` · Godot 4.2.2 · GL Compatibility · Android  
**Main base:** `13f66ec19476c9af5ed2b5c81af95e4d8a026876`  
**Parent PR:** [#193 — Normalize malformed personality data during character restore](https://github.com/ninjun42215-gif/KindleWake/pull/193)  
**Parent head:** `6a3514c785fdd98375dbbba5f4e47856c65f28d1`  
**Working branch:** `fix/rune-ap-save-normalization-2026-12-02`  
**New PR:** [#196 — Normalize malformed rune AP during party restore and progression](https://github.com/ninjun42215-gif/KindleWake/pull/196)  
**Implementation commit:** `726a37b3588938fa80f0c10d316938d563abec2e`

## Finding

Rune instances persist AP in both the party bag and equipped weapon/armor socket arrays. The campaign payload validator checks that an AP field is numeric, but a numeric type check is not the same as a finite-value check. Overflowed JSON numeric values or malformed in-memory values can therefore reach rune progression.

The runtime previously converted saved AP directly to an integer in:
- `CharacterSheet.sigil_level()`
- `CharacterSheet.sigil_ap_to_next()`
- `CharacterSheet.award_ap()`
- `RuneSystem.rune_level()`
- `ItemInfo.sigil_ap_text()`

A non-finite or extremely large value could trigger unsafe conversion or misleading progression/UI output during party restoration, rune skill calculation, forge preview or socket display.

## Implemented

- Added `RuneSystem.safe_ap()`: non-numeric and non-finite values become 0; negative AP is clamped to 0; finite fractions retain the prior integer-truncation behavior; oversized finite values are bounded at 2,147,483,647 before conversion.
- Added `RuneSystem.normalize_instance()`, preserving unknown instance metadata while normalizing AP and retaining legacy string rune records.
- Applied normalization when restoring equipped socket instances and the party rune bag.
- Routed character progression, AP-to-next display, battle AP awards, fusion mastery and socket AP text through the same safe conversion.
- Made fusion inventory matching skip non-dictionary entries instead of casting them.
- Added an isolated SceneTree regression script and dedicated Godot 4.2.2 workflow. The workflow imports the project, smoke-loads scenes, runs the focused suite, then runs the complete strict project suite.

## Compatibility and preservation

- No save-schema/version bump, migration, player-save access or persistent-field changes.
- Existing nonnegative integer AP is unchanged.
- Finite fractional legacy AP continues to truncate toward zero, matching the previous integer conversion.
- Empty socket entries remain empty; legacy string rune entries remain supported.
- Unknown rune-instance metadata (for example, the one-time mastery-copy marker) is preserved.
- No rune definitions, grade chances, AP thresholds, combat formulas, story, quests, equipment rules, UI layout or Android renderer/workflows were changed.

## Changed files

- `Kindlewake/scripts/core/rune_system.gd`
- `Kindlewake/scripts/core/character_sheet.gd`
- `Kindlewake/scripts/core/party_state.gd`
- `Kindlewake/scripts/core/item_info.gd`
- `Kindlewake/tests/rune_ap_integrity_test.gd` (new)
- `.github/workflows/rune-ap-integrity.yml` (new)
- `Kindlewake/docs/CORE_ENGINEERING_HANDOFF_2026-12-02_RUNE-AP.md` (new)

## Verification

Exact-head verification is pending. Do not report the focused suite, strict suite, Android export, emulator, or physical-device checks as passed until the corresponding workflow result is inspected.

The parent PR #193 has passing Project Health Audit, Version Sync and Workflow YAML Lint runs on its final head. Its Android build completed import, tests and APK export but its emulator stage failed with the known GLES3/SwiftShader rendering issue. This child workflow is headless and does not claim Android visual verification.

## Dependency and review order

This PR is intentionally stacked on #193 to avoid a concurrent edit to `character_sheet.gd`. Review and integrate #168 → #193 → this PR in dependency order. Keep this PR draft until its exact-head Godot checks pass and the parent chain is reviewed.
