# KindleWake QA Release Readiness — 2026-12-02 Run 20

**Repository:** https://github.com/ninjun42215-gif/KindleWake  
**Project:** `Kindlewake/` · Godot 4.2.2 · GL Compatibility · Android  
**QA branch:** `qa/project-health-audit-doc-consistency-2026-11-21`  
**QA PR:** [#172](https://github.com/ninjun42215-gif/KindleWake/pull/172)  
**Main SHA:** `13f66ec19476c9af5ed2b5c81af95e4d8a026876`

## Executive disposition

**Production release remains on hold.** Main is unchanged from 2026-11-19. This run confirms two new feature candidates have passing exact-head Godot regression workflows, but neither has Android rendering evidence. The mainline Android workflow still produces a black screenshot on its AOSP/SwiftShader emulator. A fresh QA-branch APK was exported and independently ZIP-tested, but the emulator screenshot is black and the runtime log records the known GLES3 shader-link failures and process exit.

A newly confirmed repository-governance risk is that the live `main` branch API reports `protected=false`, `protection.enabled=false`, and required status-check enforcement `off`. QA did not change repository settings.

## Repository snapshot

- Default branch: `main`
- Main head: `13f66ec19476c9af5ed2b5c81af95e4d8a026876` (latest commit 2026-11-19).
- Open PR search: **58**.
- Branch search: **201** branches (100 + 100 + 1; all pages exhausted).
- GitHub Releases endpoint: **0 published releases**.
- `allow_auto_merge=false`.
- Public branch metadata: `protected=false`; `protection.enabled=false`; `required_status_checks.enforcement_level=off`; no required contexts.
- Latest observed main Safe Auto Merge run: [#46635366879](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46635366879), skipped. No new main commit or main-targeted Godot/Android run was found.
- Main combined commit-status endpoint returned no status entries.
- The branch-protection detail endpoint itself remains inaccessible to this integration (HTTP 403), but the branch metadata response independently exposes the disabled state above.

Do not treat a green PR workflow as protection for main while required checks are not enforced. Repository protection must be configured by an authorized owner; QA made no settings changes.

## PR #197 — reset virtual-stick input on app pause/focus changes

PR: [#197](https://github.com/ninjun42215-gif/KindleWake/pull/197)  
Branch: `ux/virtual-stick-lifecycle-reset-2026-12-02`  
Base: PR #192 branch at `8395a04821e45c7ebf27934ddc1d2420f459e074`  
Final head: `a6b23f4842108ab0e02cb2d7ab4f20a90f082839`  
Comparison: **6 commits ahead / 0 behind** its parent; draft and stacked.

The child adds lifecycle handling in `virtual_stick.gd` for Android pause/resume and desktop focus-out/focus-in. It clears finger ownership, mouse state and movement; late drag events from an interrupted finger cannot reacquire the stick. The existing 156×156 hit area, 14% deadzone, signal, terrain modifiers and controller/keyboard behavior are preserved.

Exact-final-head checks:
- [Mobile Exploration Stick Validation #46824348671](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46824348671) — **passed** on `a6b23f4842108ab0e02cb2d7ab4f20a90f082839`: Godot 4.2.2 import, **20/20 scenes**, **24/24 focused virtual-stick checks**, **1,009/1,009 strict project checks**.
- [Workflow YAML Lint #46824348640](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46824348640) — **passed** on the same head.
- The focused suite directly simulates Android pause/resume, desktop focus loss/gain, late drag rejection and idle-notification idempotence.

No Android build or physical-device interruption test was run for this child. Keep it stacked on #192 and draft until parent integration and physical notification-shade/app-switch/lock-resume tests are complete.

## PR #196 — normalize malformed rune AP during restore/progression

PR: [#196](https://github.com/ninjun42215-gif/KindleWake/pull/196)  
Branch: `fix/rune-ap-save-normalization-2026-12-02`  
Base: PR #193 branch at `6a3514c785fdd98375dbbba5f4e47856c65f28d1`  
Final head: `88c0e3a7a139cf1e2a1b825841e75c980c7d34c4`  
Comparison: **5 commits ahead / 0 behind** its parent; draft and stacked.

The child adds a shared safe AP conversion for malformed/non-finite/negative/oversized rune AP, normalizes equipped socket and party-bag instances during restore, preserves legacy string entries and unknown instance metadata, and routes progression/fusion/socket UI calculations through the safe conversion. No save schema/version or migration change is introduced.

Exact-final-head checks:
- [Rune AP Restore Integrity #46806999690](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46806999690) — **passed** on `88c0e3a7a139cf1e2a1b825841e75c980c7d34c4`: Godot 4.2.2 import, **20/20 scenes**, **34/34 focused rune AP checks**, **1,009/1,009 strict project checks**.
- [Workflow YAML Lint #46806999670](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46806999670) — **passed** on the same head.
- The strict run also completed the existing 30-battle AI simulation.

No Android APK/emulator or physical-device test was run for this child. Preserve dependency order **#168 → #193 → #196**; do not integrate #196 before its parent.

## Android failure reproduced on the latest QA handoff build

Run: [Build Android APK #46634810616](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46634810616)  
PR #172 head: `d8c0609b46dc9b4892d1e27fab95982ec422c0a5`  
Actual checkout: synthetic merge commit `9646bce90afe490c5043f2ce247a39c46d5b05c7`, message “Merge d8c0609… into 13f66ec…”, with parents PR head `d8c0609…` and main `13f66ec…`.

Headless build steps passed:
- Godot 4.2.2 import: exit 0, no script errors.
- Scene smoke: **20 loaded / 0 failures**.
- Core strict suite: **1,009 checks / 0 failures**.
- Campaign lifecycle, merchant UI, title/creator UI, Act V, campaign continuity (**70/0**), Chronicle dynasty (**39/0**) and Chronicle family development (**19/0**) passed.
- APK export and upload passed.

Android emulator verification failed:
- The screenshot in [test-log artifact #15481328242](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46634810616/artifacts/15481328242) was independently opened and is completely black.
- Logcat records the global shader-variable buffer exceeding the emulator's 16,384-byte limit, four `SceneShaderGLES3: Program linking failed` errors because fragment uniforms exceed `GL_MAX_FRAGMENT_UNIFORM_VECTORS (261)`, and shader bind failure.
- Zygote records the Godot process exiting with signal 9; ActivityManager records `com.kindlewake.game` dying. No Java `FATAL EXCEPTION` or native fatal-signal stack was captured.
- The emulator job also reports ADB daemon connection failures and a malformed multi-line shell/overlay invocation where `---` and `com.android.systemui.emulation.pixel_5` are treated as shell commands. This is an additional CI harness issue, distinct from the GLES shader-link failure.
- Main's old renderer/script grep ends in `|| true`, so that grep cannot enforce a renderer-error failure gate. The later process-liveness assertion did fail on this run.

### APK artifact verification

Artifact: [#15481337867 — Kindlewake-APK](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46634810616/artifacts/15481337867)

- Artifact ZIP SHA-256: `c19b9218529e5c709b50f984a67ce1779cd61a4618e59678b05d401b34b1b6e3` (matches GitHub artifact metadata).
- Extracted `Kindlewake.apk` SHA-256: `c808be16bc1e7eb132ad64fa52070a4df1b1f27525ea787d8d9ec04d113c7e12`.
- APK size: **65,852,762 bytes**.
- ZIP CRC/integrity: passed; inner APK ZIP integrity: passed.
- Build summary reports Godot 4.2.2, ABIs arm64-v8a / armeabi-v7a / x86_64, no requested Android permissions, and a valid CI/test signing identity. The signature was reported by the build summary; this run did not independently verify it with `apksigner`.
- Test-log ZIP SHA-256: `2abda131efb1a5f82d02b4252de039548de1c9a18b28bdd1c436b99adbee054f`, matching GitHub artifact metadata.

This is an exact synthetic-merge CI candidate, **not** a standalone PR-head APK and **not** a production-signed release. Do not reuse it for another commit.

## PR #164 — alternate Android/release workflow remains the best demonstrated path

PR: [#164](https://github.com/ninjun42215-gif/KindleWake/pull/164)  
Head: `f6a4fb0b9ce3b653f96d146aef9022bcca558fb2`; 22 ahead / 0 behind main; draft.

The latest exact-head workflow evidence remains from 2026-11-26:
- [Android Build #45810983519](https://github.com/ninjun42215-gif/KindleWake/actions/runs/45810983519) — passed end-to-end on API 35 Google APIs / Pixel 5 using default graphics, with visible title/menu OCR.
- Project Health #45810983525, YAML Lint #45810983616 and Version Sync #45810983499 — passed.
- Previously inspected APK artifact #15114535341: archive SHA-256 `603b5425cb40dfd70ea396f636d1a99390931885c941060b89b692a385e342a0`; extracted APK SHA-256 `3443c5e6c552224ae378d52a22b3ea045a84380e98a01de5ec46cf7d99096998`; 65,852,762 bytes.

This is still the strongest demonstrated emulator/OCR and release-permission candidate, but it has **not** been freshly rerun on 2 December and remains unmerged. Human workflow/security review is required. It does not prove touch activation or physical-device compatibility.

## PR #189 — launcher icon Android export blocker remains

PR: [#189](https://github.com/ninjun42215-gif/KindleWake/pull/189)  
Head: `1b801de43f9e4944711a3993ff2020f9df1efbda`.

[Android Build #46238083462](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46238083462) failed before APK export. The exact preflight errors say the three Android launcher entries reference SVGs that are “missing or not a PNG”:
- `icon_main_192.svg`
- `icon_foreground.svg`
- `icon_background.svg`

The branch's icon directory contains existing PNG outputs `icon_main_192.png`, `icon_fg_432.png` and `icon_bg_432.png`. Keep the SVGs as editable source art, point Android export slots at the correct PNG outputs, and make the validator verify PNG signatures/dimensions as well as source SVG provenance. No APK was produced by the failed run; do not reuse an older APK.

## Release workflow, source handoff and asset provenance

- Main `.github/workflows/build-apk.yml` still uses AOSP ATD + forced SwiftShader, lacks an OCR visible-screen gate, and has the error-swallowing `grep ... || true` guard. Its version-tag job can attach routine CI/test APKs to GitHub Releases.
- Main `.github/workflows/publish-android-release.yml` grants `contents: write` at workflow scope and uses `github.sha` for manifest source provenance instead of the exact checked-out tag SHA. PR #164 narrows write permission to the publish job and records `git rev-parse HEAD`.
- Production signing secrets and environment reviewer requirements were not inspected. No secret values were read.
- Boss portrait PR #194 records original project-authored art and a per-asset provenance note. Shared central ledger/credits reconciliation remains coordinated with the PR that owns those shared files; do not overwrite them from a visual branch.
- No new main source-handoff run was found after the previously recorded main snapshot [#44446304164](https://github.com/ninjun42215-gif/KindleWake/actions/runs/44446304164), artifact [#14493885543](https://github.com/ninjun42215-gif/KindleWake/actions/runs/44446304164/artifacts/14493885543).

## Actions and remaining gates

- Inspected current main, all 201 branches, 58 open PRs, recent workflow runs, release endpoint, current QA handoff and active parent/child branches.
- Inspected exact-head Godot logs for #196 and #197; both dedicated validation workflows passed.
- Inspected #172's failed Android job logs and opened the actual black screenshot.
- Downloaded and ZIP-tested the #172 APK and diagnostic artifacts; verified their SHA-256 against GitHub artifact metadata.
- Confirmed main's branch metadata explicitly reports branch protection and required status-check enforcement disabled. No settings were changed.
- No gameplay runtime code, saves, assets, repository settings or release tags were changed by this QA run.

Remaining release gates:
1. Fix/replace the old AOSP/SwiftShader emulator path and require visible-screen/OCR plus renderer-error checks.
2. Human-review PR #164 and configure main branch protection/required checks through an authorized owner.
3. Fix PR #189 PNG launcher export references and rerun exact-head Android export.
4. Integrate save-normalization and mobile-stick changes only in their dependency order.
5. Run Android builds on the new feature stacks and physical-device interruption, save/load, touch, orientation, audio, memory, thermal and frame-pacing tests.
6. Verify production signing identity and environment approvals without exposing secrets.
7. Complete asset ledger/credits reconciliation and designer review of encounter balance.

**Disposition: HOLD.** No merge, force-push, branch deletion, repository-setting change, secret access, physical-device test or production release occurred.


## Independent source-handoff integrity recheck

The latest available main source snapshot is still [Manual Source Handoff run #44446304164](https://github.com/ninjun42215-gif/KindleWake/actions/runs/44446304164), artifact [#14493885543](https://github.com/ninjun42215-gif/KindleWake/actions/runs/44446304164/artifacts/14493885543).

- Downloaded artifact ZIP SHA-256: `336280efa6d5250a3c1d6880d528eda4d54948183e6b5945b10814139e7c7513`, matching GitHub artifact metadata.
- Outer ZIP integrity: passed.
- Reassembled the three source parts using the included manifest. Reassembled archive SHA-256: `ebed2bbafa78b7a3bfe1f6c096218f4c909f03e367d5ebb54e2a37a604a3ae95`, matching `PARTS-MANIFEST.json`.
- Reassembled source ZIP integrity: passed.
- `FILE-MANIFEST.json`: **370 tracked files**, **0 excluded**, **0 missing/hash/size mismatches**.
- `HANDOFF-METADATA.json` records `refs/heads/main` at exact commit `13f66ec19476c9af5ed2b5c81af95e4d8a026876`, workflow run `44446304164`, attempt 1.

The snapshot is internally intact and corresponds to current main, which has not advanced. No newer main source-handoff run was found.
