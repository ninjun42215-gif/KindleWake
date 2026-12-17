# KindleWake QA & Android Release Readiness — Run 18
Date: 2026-12-17 (Asia/Manila)

## Scope and exact baseline
- Repository: https://github.com/ninjun42215-gif/KindleWake
- Main SHA inspected: `13f66ec19476c9af5ed2b5c81af95e4d8a026876` (latest returned main commit; 2026-11-19).
- QA report branch: `qa/release-readiness-2026-12-17-run18`, created from that exact main SHA.
- The first branch inventory page returned 100 branches and a continuation cursor; the second page returned another 100. Inventory is therefore at least 200 branches and is not claimed exhaustive.
- Open PR search returned the active stack including #169, #207–#213 and older work. No merge, force-push, branch deletion, settings mutation or main write was performed.

## New exact-head result: PR #212 is now green
PR #212: https://github.com/ninjun42215-gif/KindleWake/pull/212
- Tested head: `64e0d6117c43fcb8152c9cd755aae634ffa0a898`.
- Workflow YAML Lint: https://github.com/ninjun42215-gif/KindleWake/actions/runs/49778263894 — success.
- Regional Architecture Godot Validation: https://github.com/ninjun42215-gif/KindleWake/actions/runs/49778263840 — success.
- Retrieved exact job log. Godot 4.2.2 version check, clean import/global-class registration and strict suite all completed successfully.
- Final strict output: `Checks: 1036   Failures: 0`.
- Previously stale assertions now pass: deterministic clay/slate roof variants and eight town facade variants.
- This validates the regional architecture parent test stack at the PR #212 head. It does not by itself validate dungeon child PR #209; rerun the child exact-head workflow after integrating/rebasing the corrected parent chain.

## PR #213 live checkpoint and Android build
PR #213: https://github.com/ninjun42215-gif/KindleWake/pull/213
- Exact head: `ae1f164a12c852878c59db375485a8b3428571e4`.
- YAML Lint run #49971372915: success.
- Project Health Audit #49971372887: success.
- Version Sync #49971373015: success.
- Android Build #49971372908: failure.
- Build artifact #17079075558 (Kindlewake-APK), source SHA exactly `ae1f164a12c852878c59db375485a8b3428571e4`, 65,297,854 bytes, GitHub-reported archive digest `sha256:232d5afa1e538e018ef7ac44384e69a7ede6df5f7fccffc628e5ffaf609af60f`.
- Test-log artifact #17077614449, digest `sha256:85a90a82df0d81e9b08a37061bb6b6fa380c394ff603d669c59db29b062e8c8e`.
- APK export and upload succeeded; release-attachment job was skipped (this was not a version-tag release).

### Android failure diagnosis from actual job log
Workflow run: https://github.com/ninjun42215-gif/KindleWake/actions/runs/49971372908
Job: `apk`, job ID `154030188017`.
- Godot project import, scene smoke, strict gameplay tests and APK export completed successfully.
- Emulator was configured as API 35 AOSP ATD x86_64 with forced `swiftshader_indirect`.
- Emulator initially reported `adb: device offline` while booting, then reached `sys.boot_completed=1`.
- APK installation returned `Success`; explicit Godot activity resolution and `am start -W` returned `Status: ok`.
- During the 30-second wait, emulator-runner emitted malformed overlay shell warnings: `---: inaccessible or not found` and `com.android.systemui: inaccessible or not found`.
- Final `adb shell pidof com.kindlewake.game` returned failure and the job exited 1.
- The current job log does not establish that the overlay warning caused app termination. Nor does the excerpt alone prove a fresh shader-link failure. Preserve that distinction; inspect the uploaded logcat/screenshot artifact before assigning app-side root cause.
- The workflow's renderer-error guard is currently written as `grep ... && { ...; exit 1; } || true`, which swallows the intended failure. A fatal match can therefore be hidden. Replace with an explicit conditional that exits only on a match.
- The workflow lacks screenshot OCR/visible-title assertions, so successful activity start and process check are insufficient proof of a rendered title screen.

Main Android workflow source: `.github/workflows/build-apk.yml` at main. It currently uses AOSP ATD + forced SwiftShader and does not include screenshot OCR. This is a release verification gap.

## Existing stronger Android QA work
PR #164: https://github.com/ninjun42215-gif/KindleWake/pull/164
- Its body documents a stronger API 35 Google APIs x86_64 emulator path, visible title/menu OCR, renderer-error checks, exact APK provenance and least-privilege release publishing.
- The documented complete successful emulator run #45810983519 was on an earlier head (`d82a924...`), not its latest branch head.
- Its latest head is `f6a4fb0b9ce3b653f96d146aef9022bcca558fb2`; the body records YAML lint on that latest head, but does not establish that all four checks reran on that exact latest SHA.
- Treat #164 as a valuable reviewed implementation/reference, not as proof that current main or its latest branch head is fully release-verified. Revalidate exact head and inspect diff/dependencies before any port or merge.

## GLES3 / SwiftShader issue #211
Issue #211 remains open: https://github.com/ninjun42215-gif/KindleWake/issues/211
- Historical mainline evidence records GL_MAX_FRAGMENT_UNIFORM_VECTORS / SceneShaderGLES3 failures and a black screenshot on the AOSP/SwiftShader path.
- Today's #213 log excerpt proves emulator boot, APK install and activity start, then process-liveness failure with malformed overlay warnings. It does not, by itself, prove the same shader error recurred on this exact build.
- Do not blindly lower global shader buffer limits or remove GL Compatibility. First inspect artifact #17077614449's logcat and screenshot, compare renderer errors, then reproduce with Google APIs emulator and a physical Android GPU.
- Keep emulator-runner shell/overlay correction separate from app renderer diagnosis.

## Current source and documentation integrity
- Main `project.godot`: Godot 4.2 / GL Compatibility; mobile renderer also GL Compatibility; main scene `TitleScreen.tscn`; save schema contract documented as 4 in current checkpoint PR.
- Main `Kindlewake/docs/NEXT_AI_START_HERE.md` remains stale: it identifies old main SHA `9ac0b8c229337d3ac890403d7d359862359b9e97` and older build evidence. PR #213 proposes the Dec 17 correction but is still draft; exact-head Android build failed as above. Do not treat its proposed document as merged/current main.
- Main has no published GitHub release reported by current open-PR context; no production-signed release was verified in this run.
- Prior asset provenance notes remain a review input; no new asset licence inspection was performed this run.
- Branch protection/ruleset configuration was not rechecked.

## Required next actions
1. Inspect/download artifact #17077614449 and inspect its logcat and screenshot; classify whether the process exit is a renderer failure, startup delay, or harness/ADB problem.
2. Fix the swallowed grep guard and malformed emulator overlay handling independently; retain process-liveness.
3. Re-run a visible-title OCR smoke on API 35 Google APIs x86_64 using a pinned, reviewed workflow/action setup. Confirm exact tested SHA and artifact checksum.
4. Revalidate PR #164 at its current head before porting its stronger emulator workflow to main.
5. Re-run PR #209's exact-head dungeon validation after the #169/#212 architecture parent stack is reconciled; do not merge the child standalone.
6. Keep physical-device testing separate: touch, title→creator→new game, Chapter 1 gate, battle input, pause/resume, save→kill→Continue, frame pacing and memory.
7. Keep release signing and `contents: write` restricted to the protected tag-publication job. Never expose signing secrets.

## Release disposition
- Regional architecture strict regression on PR #212 exact head: **PASS, 1,036 checks / 0 failures**.
- PR #213 YAML lint, Project Health Audit, Version Sync: **PASS** on exact head.
- PR #213 Android APK export/upload: **PASS**; emulator runtime verification: **FAIL**.
- Production release: **HOLD**.
- Physical Android device test: **not performed**.
- No main changes, merges, force-pushes, branch deletions, repository-setting changes or secret access.
