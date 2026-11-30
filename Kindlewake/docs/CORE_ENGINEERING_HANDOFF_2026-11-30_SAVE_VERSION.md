# Core engineering handoff — save version metadata integrity (2026-11-30)

**Repository:** https://github.com/ninjun42215-gif/KindleWake  
**Project:** `Kindlewake/` · Godot 4.2.2 · GL Compatibility · Android  
**Main base:** `13f66ec19476c9af5ed2b5c81af95e4d8a026876`  
**Parent PR:** [#184 — Harden companion quest completion save normalization](https://github.com/ninjun42215-gif/KindleWake/pull/184)  
**Grandparent PR:** [#179 — Cap holding garrisons and validate troop reserve transfers](https://github.com/ninjun42215-gif/KindleWake/pull/179)  
**Feature PR:** [#191 — Reject malformed and fractional save version metadata](https://github.com/ninjun42215-gif/KindleWake/pull/191)  
**Branch:** `fix/save-version-metadata-integrity-2026-11-30`  
**Code/test head verified by first CI pass:** `97568ad74e49ba0a672b8eeceb60bc192bc8ff97`  
**Status:** implementation and regression tests passed; final documentation-head CI is required; Android emulator remains blocked.

## Finding

`SaveSystem._decode_envelope()` accepted both integers and floats for `meta.save_version`, then immediately cast the value to `int`. A checksum-valid version such as `4.5` could therefore be truncated to `4` and treated as a current schema-4 save. Non-finite floats could reach integer conversion, and an extremely large future float could overflow before the future-version guard.

This was a metadata-validation defect. It did not require changing the payload format or save schema.

## Implemented

In `Kindlewake/scripts/core/save_system.gd`:

- Integer values retain their existing handling.
- Float values must be finite, at least 1.0 and exactly integral.
- Finite integral float versions above the current save version are classified as newer **before** any integer cast.
- Valid integer-valued floats (for example, `4.0`) remain accepted for compatibility.
- Legacy envelopes that omit `save_version` still use the existing v1 default.
- Future-version primaries still block fallback to an older backup; malformed fractional primaries may recover from a valid backup.

No save schema/version bump, migration, payload rewrite, player-data mutation, story change or gameplay-rule change.

## Regression coverage

New standalone suite: `Kindlewake/tests/test_save_version_metadata.gd`.

The suite covers current and legacy integer versions, integer-valued floats, fractional and near-integer values, zero/negative values, NaN, positive/negative infinity, wrong types, missing-version legacy behavior, future versions, very large future values, fractional-primary backup recovery and future-version no-downgrade behavior.

The strict Android build runner registers this suite in `Kindlewake/tools/build_apk.py`.

### Exact code/test-head results — 2026-11-30

All results below are from head `97568ad74e49ba0a672b8eeceb60bc192bc8ff97`:

- [Project Health Audit #2350](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46350825164) — passed.
- [Workflow YAML Lint #3453](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46350825187) — passed.
- [Synchronize Project Version #839](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46350825245) — passed.
- [Build Android APK #1399](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46350825251) — import, strict tests, APK export and upload passed; Android emulator launch/process-survival step failed.

Godot 4.2.2 output:

- First import: exit 0, no script errors.
- Scene smoke: 20 loaded, 0 failures.
- Main strict suite: 1,009 checks, 0 failures.
- Campaign lifecycle: 0 failures.
- Merchant UI and title/creator UI: passed.
- Act V: 0 failures.
- Campaign continuity: 70 checks, 0 failures.
- Chronicle dynasty: 39 checks, 0 failures.
- Chronicle family: 19 checks, 0 failures.
- Garrison integrity: 22 checks, 0 failures.
- Companion quest normalization: 24 checks, 0 failures.
- New save version metadata suite: **41 checks, 0 failures**.
- Balance report: completed.
- APK export: successful; signature reported valid; ABIs arm64-v8a, armeabi-v7a and x86_64; no Android permissions requested.

## APK candidate and diagnostics

Exact code/test-head APK artifact: [#15346790042](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46350825251/artifacts/15346790042).

- Archive: 65,298,991 bytes.
- Archive SHA-256: `91a1f49be8b94722f1ddc1779d649c2c70a5821a39badeae951ff588db81ef00`.
- Extracted APK: 65,852,762 bytes.
- Extracted APK SHA-256: `0be30d50df337c96c61a0fb576a0c781069e48df25906cd571b4a9dadcf978f2`.

Diagnostic logs and screenshot: [artifact #15346431165](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46350825251/artifacts/15346431165).

The emulator installed and started the app, but the captured screenshot is completely black. Logcat reports four `SceneShaderGLES3: Program linking failed` errors because fragment shader active uniforms exceed `GL_MAX_FRAGMENT_UNIFORM_VECTORS (261)`. The process then died before the liveness check. No Java `FATAL EXCEPTION` or native fatal signal was captured. This remains an Android emulator rendering/process-survival blocker; it is not attributed to the save metadata change and is not proof of failure on every physical handset.

Do not treat APK export, headless tests or process launch as visual or physical-device approval.

## Changed files in this increment

1. `Kindlewake/scripts/core/save_system.gd`
2. `Kindlewake/tests/test_save_version_metadata.gd` (new)
3. `Kindlewake/tools/build_apk.py`
4. `Kindlewake/docs/CORE_ENGINEERING_HANDOFF_2026-11-30_SAVE_VERSION.md` (this file)

## Stack and review constraints

This feature branch was created from PR #184's exact head `fab926e41b0f7476894478de5e4de27eabbeb94e`, which is itself stacked on PR #179. The feature PR was temporarily targeted at main to trigger the repository's main-targeted CI. Retarget PR #191 to `fix/companion-quest-save-normalization-2026-11-27` after final-head checks complete.

Keep PR #191 draft and unmerged. Do not merge independently of #184/#179. Main remains unchanged at `13f66ec19476c9af5ed2b5c81af95e4d8a026876`.

## Next steps

1. Run all exact-head checks again after this handoff-only commit.
2. Retarget PR #191 to its parent branch after the exact-head run finishes.
3. Keep the Android emulator failure assigned to QA PR #164; inspect the renderer/shader issue independently of this save change.
4. Preserve schema 4 and existing v1–v4 migration behavior.
5. Require physical-device save → kill/relaunch → Continue testing before release approval.
