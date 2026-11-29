# KindleWake QA and Android release-readiness — 29 November 2026 (Run 17)

**Repository:** https://github.com/ninjun42215-gif/KindleWake  
**Project:** `Kindlewake/` · Godot 4.2.2 · GL Compatibility · Android  
**Audit time:** 2026-11-29 18:16 Asia/Manila  
**Disposition:** **Not production-release-ready.** No merge or release publication was performed.

## 1. Live repository snapshot

- Default branch: `main`.
- Exact main SHA: `13f66ec19476c9af5ed2b5c81af95e4d8a026876`, authored 2026-11-19 02:42:49Z. Main has not advanced.
- Branch search pagination: 100 + 94 = **194 branches** (a final page returned zero).
- Open PR search: **51 open PRs**; **49 drafts**. The two non-draft PRs are #22 and #23.
- Published GitHub Releases: **0**.
- Repository metadata reports native auto-merge disabled.
- Repository rulesets endpoint returned an empty array. The branch-protection detail endpoint returned HTTP 403 to the connected integration; required checks/review settings therefore could not be independently verified. No repository settings were changed.
- Recent branch-filtered main Actions runs are Safe Auto Merge only. Latest [#46238132259](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46238132259) was skipped; main SHA remained unchanged. No newer main Android, project-health or source-handoff run was found in the queried window.
- The last recorded main Android build remains [#44446304169](https://github.com/ninjun42215-gif/KindleWake/actions/runs/44446304169). The last previously verified main source snapshot remains [#44446304164, artifact #14493885543](https://github.com/ninjun42215-gif/KindleWake/actions/runs/44446304164/artifacts/14493885543); it is not a fresh Run 17 backup.

### Divergent non-draft PRs

- [#22](https://github.com/ninjun42215-gif/KindleWake/pull/22): head `95a5116be4064a1fbc295c977681ef64468bf78c`, 1 ahead / **198 behind** main; GitHub says mergeable, but the base is stale.
- [#23](https://github.com/ninjun42215-gif/KindleWake/pull/23): head `af7641094b5fe2a127bea9350d3f730103cf580d`, 6 ahead / **198 behind** main; GitHub reports not mergeable.
- Do not bulk-merge either branch. Require selective reconciliation and fresh main-based checks.

## 2. Android renderer and emulator evidence

The old main workflow remains unsafe as a visual gate:
- `.github/workflows/build-apk.yml` uses AOSP ATD and `-gpu swiftshader_indirect`.
- It checks process liveness but has no OCR requirement for visible title/menu content.
- Its fatal/script grep uses `grep ... && { ...; exit 1; } || true`, which can swallow a detected match.
- It retains a tag-triggered job with `contents: write` that can attach routine CI APKs to GitHub Releases.

PR #164's alternate API 35 Google APIs x86_64 emulator/OCR path is still the only demonstrated successful visual CI route on its current head:
- [PR #164](https://github.com/ninjun42215-gif/KindleWake/pull/164), head `f6a4fb0b9ce3b653f96d146aef9022bcca558fb2`, 22 ahead / 0 behind main.
- [Android Build #45810983519](https://github.com/ninjun42215-gif/KindleWake/actions/runs/45810983519), Project Health #45810983525, YAML Lint #45810983616 and Version Sync #45810983499 all passed on that recorded head. The Android run verified title/menu OCR and renderer-error guards.
- This is a CI workflow correction, not a GLES3 renderer fix and not physical-device testing. PR #164 remains draft/unmerged pending human workflow/security review.

## 3. PR #170 — battle turn soft-lock fix

[PR #170](https://github.com/ninjun42215-gif/KindleWake/pull/170)  
Head: `85f5366a197ba3e55a9eecb0aff911f13e0876ed`; 8 ahead / 0 behind main; draft.

The latest exact-head checks:
- [Project Health #46222497932](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46222497932) — passed.
- [Workflow YAML Lint #46222497953](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46222497953) — passed.
- [Version Sync #46222497848](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46222497848) — passed.
- [Build Android APK #46222497831](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46222497831) — import, scene smoke, gameplay tests and APK export/upload passed; Android emulator verification failed.

Exact-head build summary:
- Godot 4.2.2 import: exit 0, no script errors.
- Scene smoke: 20 scenes, 0 failures.
- Core suite: 1,009 checks, 0 failures.
- Campaign continuity: 98 checks, 0 failures, including terminal commander/protagonist status-death and legacy terminal-snapshot restoration cases.
- Chronicle dynasty: 39 / 0; family development: 19 / 0.
- Campaign lifecycle, merchant UI, title/creator UI, Act V and balance report passed.

### Android failure diagnosis

I downloaded and inspected test-log artifact [#15293888828](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46222497831/artifacts/15293888828). Its screenshot is completely black. Logcat records four `SceneShaderGLES3` program-link failures because fragment uniforms exceed `GL_MAX_FRAGMENT_UNIFORM_VECTORS (261)`; the Godot process then dies. The emulator also intermittently reports `adb: device offline` during boot. The evidence confirms a renderer failure on this SwiftShader path, not merely an ADB-only false alarm. No Java `FATAL EXCEPTION`, native fatal-signal stack trace or GDScript/parse error was captured.

### APK provenance and independent integrity check

The PR workflow checked out GitHub's synthetic pull-request merge commit:
- Tested checkout SHA: `2372a648b49f7dba61a775946633d1058b7c3fc2`.
- Parent 1: main `13f66ec19476c9af5ed2b5c81af95e4d8a026876`.
- Parent 2: PR head `85f5366a197ba3e55a9eecb0aff911f13e0876ed`.

This is a **merge-candidate build**, not a standalone build of the PR head SHA. The exact checkout SHA was confirmed from the workflow log and GitHub commit object.

APK artifact [#15294108263](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46222497831/artifacts/15294108263):
- ZIP size: 65,298,122 bytes.
- ZIP SHA-256: `93d31ef99adfcce8ed3b6324c5f55a25b9265dae2d319dae87d1b040785b1afc`; independently computed and matches GitHub artifact metadata.
- Extracted APK: 65,852,762 bytes.
- APK SHA-256: `ee347ddef5f144e91f9cd4ee62bf11e17364aa10c1c2799bead43bf7c191eef0`; matches the full hash prefix recorded in `BUILD_SUMMARY.txt`.
- Outer ZIP integrity and inner APK ZIP integrity passed.
- Build summary reports ABIs arm64-v8a / armeabi-v7a / x86_64, no requested Android permissions and a valid CI/test signing certificate.

The APK is CI/test-signed and fails the emulator visual/runtime gate. It is not a production release or device-approved build.

QA updated PR #170 comment [#7250368270](https://github.com/ninjun42215-gif/KindleWake/pull/170#issuecomment-7250368270) with the final renderer evidence, synthetic merge SHA and hashes.

## 4. PR #189 — launcher icon export blocker

[PR #189](https://github.com/ninjun42215-gif/KindleWake/pull/189)  
Head: `1b801de43f9e4944711a3993ff2020f9df1efbda`; 10 ahead / 0 behind main; draft.

- Project Health #46238083489, YAML Lint #46238083488, Version Sync #46238083418 and Launcher Icon Validation #46238083739 passed.
- [Android Build #46238083462](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46238083462) failed during offline export preflight, before APK export. No APK artifact was produced.

Exact errors:
- `launcher_icons/main_192x192`: `icon_main_192.svg` is missing or not a PNG.
- `launcher_icons/adaptive_foreground_432x432`: `icon_foreground.svg` is missing or not a PNG.
- `launcher_icons/adaptive_background_432x432`: `icon_background.svg` is missing or not a PNG.

The branch already contains `icon_main_192.png`, `icon_fg_432.png` and `icon_bg_432.png`, but `export_presets.cfg` points the Android launcher fields at SVGs. The custom validator asserts those same SVG references, so it validates the invalid expectation rather than Godot's PNG requirement.

QA posted blocker comment [#7254384108](https://github.com/ninjun42215-gif/KindleWake/pull/189#issuecomment-7254384108). Safe correction: retain SVG source art, point Android launcher fields at the PNG outputs, and update the validator to check PNG signatures and dimensions (plus deterministic conversion if generated). Re-run exact-head export and launcher-mask review.

## 5. Chronicle and atlas UI candidates

### PR #188 — Chronicle of Houses mobile UI

[PR #188](https://github.com/ninjun42215-gif/KindleWake/pull/188)  
Head: `fba57e8ab40bea9a16478efd566fecb398c20b75`; 2 ahead / 0 behind main; draft.

- Project Health #46235684002, YAML Lint #46235684023, Version Sync #46235683988 and Chronicle House Art Validation #46235684036 passed.
- Android Build #46235684031 failed at emulator process verification after import, scene smoke, strict tests and APK export/upload completed. The job log records ADB offline during emulator boot and a later missing-process check. No physical-device result exists.
- The art validator does not replace a Godot editor screenshot or unlocked Chronicle walkthrough. Keep draft pending visual and touch verification.

### PR #176 — parent campaign atlas cartography

[PR #176](https://github.com/ninjun42215-gif/KindleWake/pull/176)  
Head: `914abbc32dd8f43c9c2d61e181e86d7800bae0b3`; 10 ahead / 0 behind main; draft.

The latest recorded head has Project Health, YAML Lint and Version Sync passes, but Android Build #45127323224 failed on the old emulator path. Its body records the earlier implementation head and says editor screenshot and physical touch/frame-pacing review remain outstanding.

### PR #190 — regional field guide child

[PR #190](https://github.com/ninjun42215-gif/KindleWake/pull/190)  
Head: `d030c1c84eaab8b862b5d602e0ece439f7e65914`; 3 ahead / 0 behind parent #176.

Only [Workflow YAML Lint #46239648999](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46239648999) has run and passed on this exact head. The PR body explicitly states that Godot import/headless smoke, editor screenshots, Android touch scrolling, imported texture size/VRAM and frame pacing have **not** been executed. Keep it stacked on #176 and draft. Its tests should be run on the exact child head after parent reconciliation; do not reuse the parent's earlier APK or checks.

## 6. Release workflow and artifact provenance

Main's current `build-apk.yml` still has the old SwiftShader visual gate, the swallowed-error shell expression and a routine tag-release attachment job with `contents: write`.

Main's current `publish-android-release.yml` still grants workflow-wide `contents: write` and records `SOURCE_SHA: ${{ github.sha }}` rather than the exact commit checked out from the requested immutable tag.

PR #164 narrows routine build permissions to read, moves production write permission to the publishing job, records `git rev-parse HEAD` after checking out the requested tag, and adds API 35 Google APIs/OCR visual checks. Its current release workflow also verifies the configured production certificate fingerprint. The existence/values of production secrets and environment reviewers were not inspected; no secret values were accessed.

### Candidate artifact provenance gap

The PR #170 artifact was built from the synthetic merge commit, but `BUILD_SUMMARY.txt` recorded the APK hash and omitted source commit identifiers. QA posted [comment #7254427633](https://github.com/ninjun42215-gif/KindleWake/pull/164#issuecomment-7254427633) on PR #164 requesting each candidate artifact include:
- actual checked-out SHA (merge commit for PR events);
- PR head SHA and base SHA;
- event, run ID/attempt, source branch and base ref;
- Godot version, ABIs, APK size/SHA-256 and CI signing-certificate fingerprint.

This will prevent future reports from confusing the PR head with the synthetic merge tree actually tested/exported.

## 7. Actions and changes performed this run

- Inspected live main, 194 branches, 51 open PRs, 49 drafts, current main Actions runs, release list and relevant workflow source.
- Inspected exact-head PR #170, #164, #172, #176, #188, #189 and #190 metadata/CI evidence.
- Downloaded and independently hashed PR #170 APK and test-log artifacts; inspected its black screenshot and renderer logcat.
- Posted/updated QA comments:
  - #170 comment #7250368270 — final renderer failure, test results, source merge SHA and APK hashes.
  - #189 comment #7254384108 — Android PNG export blocker and validator false-positive.
  - #164 comment #7254427633 — candidate artifact source-provenance manifest request.
- No code, game content, save data, workflows or repository settings were modified in this run. No branch was merged, force-pushed or deleted.

## 8. Remaining release gates

1. Human review of PR #164's alternate emulator and least-privilege production-release workflow.
2. Fix PR #189's Android launcher PNG references and validator; obtain a fresh exact-head APK export.
3. Re-run PR #170 on the API 35 Google APIs/OCR path after workflow integration; retain its 98-check campaign-continuity regression.
4. Run PR #190's exact-head Godot 4.2.2 import and scene smoke after parent #176 reconciliation; inspect all seven continent dossiers in portrait/landscape and verify touch scrolling.
5. Complete Chronicle UI and audio/launcher visual reviews on phone-sized targets.
6. Reconcile all new visual assets with the central provenance ledger and credits.
7. Physical Android testing: touch/navigation, save/load/migration, orientation, pause/resume, audio, memory, thermal behavior and frame pacing.
8. Verify production signing secrets and required environment approvals through an authorized human release review.
9. Generate a fresh main source-handoff snapshot after main advances.

**Final disposition:** the battle-turn regression is green in headless CI, but its Android candidate is black on the old SwiftShader path. PR #189 has a confirmed export-configuration blocker. PR #190 remains untested beyond YAML lint. No physical Android handset was tested; no production APK or GitHub Release was published.
