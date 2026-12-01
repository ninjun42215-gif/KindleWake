# KindleWake QA Release Readiness — 2026-12-01 Run 19

Repository: https://github.com/ninjun42215-gif/KindleWake  
Project: `Kindlewake/` · Godot 4.2.2 · GL Compatibility · Android  
QA branch: `qa/project-health-audit-doc-consistency-2026-11-21`  
QA PR: [#172](https://github.com/ninjun42215-gif/KindleWake/pull/172)  
Main SHA at inspection: `13f66ec19476c9af5ed2b5c81af95e4d8a026876`

## Executive disposition

**Release remains on hold.** Main has not advanced since 2026-11-19. The legacy Android workflow still exports an APK but produces a black emulator capture and records GLES3 shader-link failures; the app process then exits with signal 9. A separate launcher-icon branch still fails before APK export because Android export preset entries reference SVGs rather than PNGs.

Positive results this run:
- PR #193 personality normalization: headless import, scene smoke, core strict suite, character persistence and title/creator UI tests passed on its tested combined tree.
- PR #194 named-boss portrait identity: exact final visual-validation head passed.
- PR #195 briefing/result portrait cards: exact final visual-validation head passed, including 1,106 strict checks.
- APK and test-log artifacts for PR #193 and the prior QA handoff build were downloaded, ZIP-tested and hashed.

No physical Android handset was tested. No production-signed APK or release was approved.

## Repository snapshot

- Default branch: `main`
- Main SHA: `13f66ec19476c9af5ed2b5c81af95e4d8a026876`
- Main latest commit: 2026-11-19, “Document local architecture tile atlas production pass”.
- Open PR search returned **56** open PRs.
- Branch search returned **199** branches across two full pages; the third page was empty.
- GitHub Releases endpoint returned an empty list.
- `allow_auto_merge=false`.
- Rulesets endpoint returned an empty list.
- Branch-protection detail could not be read by the connected integration (HTTP 403); protection requirements remain unverified.

The latest main-branch workflow runs returned were Safe Auto Merge runs only; the two latest, #46570323907 and #46570171446, were skipped. No new main-branch Godot or Android validation was found after the 2026-11-19 main commit.

## PR #193 — personality save normalization

PR: [#193](https://github.com/ninjun42215-gif/KindleWake/pull/193)  
Current head: `6a3514c785fdd98375dbbba5f4e47856c65f28d1`  
Current base: `fix/character-sheet-appearance-save-guard-2026-11-20` at `e33a591ba5e08a9802499e9e5979d81ea990c0cc`  
Current compare: 6 commits ahead / 0 behind its parent. Draft; do not integrate before PR #168.

Exact recorded checks on head `6a3514c785fdd98375dbbba5f4e47856c65f28d1`:
- [Project Health #46569948687](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46569948687) — passed.
- [Workflow YAML Lint #46569948790](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46569948790) — passed.
- [Version Sync #46569948800](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46569948800) — passed.
- [Android Build #46569948822](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46569948822) — failed at emulator verification after APK export/upload.

The Android run was triggered while the PR temporarily targeted main. Its checked-out synthetic merge ref was `548fee77da025773698fcfa261e12cd533f41ef8`, with message “Merge 6a3514c… into 13f66ec…”. The PR is now stacked on #168 at `e33a591…`; do not describe this as a current PR event against that stacked base. The tested source tree contained the #168 parent changes plus the #193 child changes.

### Headless results from that build

- Godot 4.2.2 import: exit 0, no script errors.
- Scene smoke: 20 loaded, 0 failures.
- Core strict suite: 1,009 checks, 0 failures.
- Character-sheet persistence suite: **20 checks, 0 failures** (7 appearance-preservation/fallback checks plus 13 personality normalization checks).
- Title/creator UI suite: **64 assertions, 0 failures**. It covers presentation radio choices, 12 portrait options, live preview, saved protagonist/party/battle portrait identity, origin/discipline/weapon/temperament touch selection, attribute controls and title/Continue state.
- Campaign lifecycle, merchant UI, Act V, campaign continuity, Chronicle dynasty and Chronicle family-development suites passed.
- Balance report completed; see the balance note below.

### Android failure evidence

Artifacts:
- [Test logs #15450575889](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46569948822/artifacts/15450575889), archive digest `82946e9284d05d563f20c541cee80403be27082b4028750bdbe7a3bebf86d62b`.
- [APK #15448804478](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46569948822/artifacts/15448804478), archive digest `6b51390e293ee496165d3ccd7304936bf20eacef5a8e75c71fb0faef02803e13`.
- Extracted APK SHA-256: `a4a30c451186eb9fa8544ba69e323aafb77c43bdf633c09b8735d0bfce832f7f`.
- APK size: 65,852,762 bytes. ZIP and APK archive integrity passed. CI/test signature was valid; this is not a production signing claim.

I opened the uploaded emulator screenshot: it is fully black. Logcat shows:
- `rendering/limits/global_shader_variables/buffer_size` exceeds the reported 16,384-byte maximum.
- Four `SceneShaderGLES3: Program linking failed` messages.
- Fragment shader active uniforms exceed `GL_MAX_FRAGMENT_UNIFORM_VECTORS (261)`.
- Activity/window death; Zygote reports process exit due to signal 9 (Killed).
- No Java `FATAL EXCEPTION` or native fatal-signal stack was captured. The exact reason for signal 9 is not established; the shader failures are correlated observations, not proven cause.

The current main `build-apk.yml` still uses `aosp_atd` with `-gpu swiftshader_indirect`. Its renderer/script grep ends in `|| true`, so matching errors are swallowed; the later `pidof` assertion does detect that the app process has died. The screenshot/OCR gate is absent from main.

## PR #194 — named boss portrait identities

PR: [#194](https://github.com/ninjun42215-gif/KindleWake/pull/194)  
Exact final head: `4c374c3a90cb93098b6427d932c82496a218b321`  
Base: PR #183 head `c1acdd413b58dd986e710074847b65efba6a3f78`  
Compare: 7 commits ahead / 0 behind parent. Draft and stacked; integrate only after #171 and #183.

- [Visual Content Validation #46596646376](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46596646376) — passed on exact final head.
- [Workflow YAML Lint #46596718920](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46596718920) — passed on exact final head.
- Godot 4.2.2 import, 20-scene smoke and 1,101 strict checks passed, including nine explicit commander portrait cases and rejection of generic/shared portrait fallback.
- Earlier intermediate run #46596275860 failed one strict assertion: `boss portrait mapping is explicit: hask_convoy_champion`. The final exact head contains the documented Hask alias and passes; this is a resolved intermediate failure, not a current final-head failure.
- Eight new portraits are original project-authored SVGs with a dedicated provenance document. No third-party asset pack was added. Actual device texture residency and frame pacing remain unmeasured.

## PR #195 — commander identity in briefing and result

PR: [#195](https://github.com/ninjun42215-gif/KindleWake/pull/195)  
Exact head: `d31285064201721751e080e02d8b13957b807961`  
Base: PR #194 exact head `4c374c3a90cb93098b6427d932c82496a218b321`  
Compare: 4 commits ahead / 0 behind parent. Draft and stacked; integrate only after #194.

- [Visual Content Validation #46598771455](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46598771455) — passed on exact head.
- [Workflow YAML Lint #46598779751](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46598779751) — passed on exact head.
- Godot import and 20-scene smoke passed; strict suite: **1,106 checks, 0 failures**.
- The five new assertions verify builder creation, briefing/result integration, 72×72 portrait sizing and resolver use. They are source-contract assertions, not rendered layout assertions.
- No Project Health, Version Sync, Android build, emulator screenshot or physical-device test is recorded on this child head.
- Code review found no obvious allowlist/fallback logic regression. Visual review still needs 16:9 and compact-phone screenshots, long boss names, safe-area/narrow-width checks and confirmation that the card does not obscure briefing/result controls. The 300 logical-pixel details minimum plus 72-pixel portrait, gap and panel margins yields an approximately 410-pixel minimum card width; this is a responsive-layout risk to verify, not a confirmed clipping defect.

Dependency order: **#171 → #183 → #194 → #195**. Preserve the stack.

## Android workflow and release security

Current main `.github/workflows/build-apk.yml`:
- Routine build job is read-only for repository contents.
- Android smoke still uses AOSP ATD + forced SwiftShader.
- Renderer/script error guard uses `grep ... && exit 1 || true`.
- Routine version-tag builds attach the APK produced by the CI/test build to a GitHub Release via a write-capable tag job. This is not production signing; avoid presenting such an APK as a production release.

Current main `.github/workflows/publish-android-release.yml`:
- Uses the `android-production` environment and checks the configured keystore/certificate fingerprint before publication.
- Workflow-level `contents: write` is broader than necessary; scope write permission to the publishing job.
- After checking out `inputs.tag`, the manifest currently sets `SOURCE_SHA: ${{ github.sha }}`. For workflow_dispatch, that may describe the dispatch ref rather than the tag checkout. Use `git rev-parse HEAD` after checkout and verify it equals the immutable tag commit.
- Required environment reviewers and production signing secret availability were not inspected. No secret values were read.

[PR #164 — Android emulator and release workflow hardening](https://github.com/ninjun42215-gif/KindleWake/pull/164), head `f6a4fb0b9ce3b653f96d146aef9022bcca558fb2`, remains draft, 22 commits ahead / 0 behind main. Its 2026-11-26 exact-head Project Health, YAML, Version Sync and Android Build checks all passed. It is the best demonstrated alternative CI route, but needs human workflow/security review and fresh validation before integration.

## Other active candidates

- **PR #189 — launcher icon:** head `1b801de43f9e4944711a3993ff2020f9df1efbda`. Project Health, YAML, Version Sync and icon validation passed; [Android Build #46238083462](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46238083462) failed before APK export. Exact errors: `icon_main_192.svg`, `icon_foreground.svg` and `icon_background.svg` are “missing or not a PNG” for the three Android launcher preset slots. No APK was produced. Keep SVG as editable source but point export slots to valid PNG outputs and validate PNG dimensions/signatures.
- **PR #191 — save-version metadata:** head `5a7477364bf68f47b914c85f2ac01005e8c5dd7e`, stacked on companion quest normalization. Project Health, YAML and Version Sync passed; Android Build #46351464290 failed at emulator verification. Preserve parent order.
- **PR #192 — mobile exploration stick:** head `8395a04821e45c7ebf27934ddc1d2420f459e074`. Its 14 focused touch checks, Project Health, YAML and Version Sync passed; Android Build #46374689926 failed at emulator verification. Focus-loss/pause reset and physical multi-touch behavior remain unverified.
- **PR #172 — this QA handoff:** head before this report was `7ee80f1af942afca6cc8310f5c7a8c258e401f45`, 30 ahead / 0 behind main. Its Android run #46410650521 failed at emulator verification after import, 20 scenes, 1,009 strict checks, lifecycle/UI suites, APK export and upload passed. Test-log artifact #15374455846 digest: `32ef835c604bc19114982df6431ec49b67cfe82c34000973339eb4a2b8e3857c`. APK artifact #15374180740 digest: `b229b25db3e25325f0eca43a74a09a2bf05d6bff1c47928de9dbe794be870adf`; extracted APK SHA-256: `fae55168dc7a01aafa2c2388b950b50330538f8af256f90994a98828fb6376d2`, 65,852,762 bytes. The screenshot is black; logcat repeats the four GLES3 uniform-limit failures and records process exit signal 9. Synthetic merge checkout: `303cf6f` (QA head `7ee80f1…` into main `13f66ec…`).

## Balance and gameplay observations

The PR #193 build's `balance_report.gd` completed 30 AI-vs-AI battles per scenario:
- 57% win — labelled hard.
- 100% — easy.
- 80% — fair.
- 97% — easy.
- 100% — easy.

The report's own fair benchmark is 60–90%. This suggests encounter difficulty is uneven (one hard, three easy, one fair) and warrants designer review; AI-vs-AI is not a substitute for human playtesting. A separate 30-battle simulation in the strict suite completed all battles, with the player side winning 18/30 and 17.5 average turns. No balance data was changed by QA.

## Actions taken and remaining risks

- Downloaded and inspected PR #193 test logs and black emulator screenshot; independently verified the ZIP and inner APK SHA-256.
- Downloaded and inspected the Run 18 QA build logs and black emulator screenshot; independently verified the ZIP and inner APK SHA-256.
- Inspected PR #194's failed intermediate strict-test log and confirmed the Hask mapping assertion was corrected on the final head.
- Verified PR #195 exact-head Visual Content Validation log reports 1,106 checks and 0 failures.
- Reviewed main Android build and production release workflow configuration.
- No gameplay/runtime source, save files, assets, branch settings or repository settings were changed by QA.
- Remaining blockers: GLES3 shader/rendering failure and unexplained signal-9 process exit; main Android visual gate false-positive; PR #189 PNG export preflight; physical-device testing; production signing/reviewer configuration; release-manifest source SHA; and encounter balance review.

**Release decision: HOLD.** No merge, force-push, branch deletion, repository-setting change, secret access or release publication occurred.


## Additional verification of PR #164 Android candidate (independent artifact inspection)

I re-downloaded and opened the exact-head [PR #164 Android test-log artifact #15112392796](https://github.com/ninjun42215-gif/KindleWake/actions/runs/45810983519/artifacts/15112392796) and the APK artifact #15114535341.

- [Android Build #45810983519](https://github.com/ninjun42215-gif/KindleWake/actions/runs/45810983519) completed successfully on PR head `f6a4fb0b9ce3b653f96d146aef9022bcca558fb2`; its checkout was synthetic merge commit `b412f70` (PR head into main `13f66ec`).
- The Pixel 5 API 35 Google APIs screenshot was visually inspected: the KindleWake title and menu labels are visible and legible. OCR output includes `KINDLEWAKE`, `NEW GAME` and `SETTINGS`. Activity dumpsys shows the Godot activity resumed. Captured logcat has no SceneShaderGLES3 / GL_MAX_FRAGMENT_UNIFORM_VECTORS failures and no Java/native fatal exception.
- APK archive SHA-256: `603b5425cb40dfd70ea396f636d1a99390931885c941060b89b692a385e342a0`.
- Extracted APK SHA-256: `3443c5e6c552224ae378d52a22b3ea045a84380e98a01de5ec46cf7d99096998`.
- APK size: 65,852,762 bytes. ZIP and inner APK integrity checks passed. It is still a CI/test-signed candidate, not a production release.

This independently confirms that PR #164's Google APIs/default-graphics + OCR route renders the title screen where the old AOSP ATD/SwiftShader route yields a black screen. It does not prove tap activation or physical-device compatibility. PR #164 remains draft and requires human workflow/security review.

## Run 19 QA handoff CI

On initial report head `9943855b67a7dc463011038623d53a6a079d9b10` (31 ahead / 0 behind main), exact-head Project Health #46634365612, Workflow YAML Lint #46634365762 and Version Sync #46634365628 passed. Android Build #46634365795 was still in progress at the last poll; no outcome or artifact is claimed for that head in this report.
