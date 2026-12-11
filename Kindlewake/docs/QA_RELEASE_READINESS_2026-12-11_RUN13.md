# KindleWake QA & Android release-readiness — Run 13 (2026-12-11)

## Executive disposition

**Production release: HOLD.** Main remains unchanged. The save-integrity PR has strong headless coverage, but the latest diagnostic APK from the Dec 10 QA head still renders a completely black emulator screenshot and exits with signal 9. Separately, the regional-interior watchdog received a second focused fix after its Godot-version guard failed; no successful Godot interior test is yet established for the new head.

No game runtime, story, map, save, asset, project setting, release secret or main-branch content was changed in this run. A one-line workflow correction was committed to the existing dedicated QA branch for PR #203. A new documentation-only QA branch and PR record this run.

## Repository snapshot

- Default branch: main
- Main SHA: `13f66ec19476c9af5ed2b5c81af95e4d8a026876`
- Latest commit returned for main: Nov 19, 2026, “Document local architecture tile atlas production pass”.
- Open PR search returned 62 results.
- Branch search was paginated across two pages; 200 branch names were returned.
- No merge or main update performed.
- Earlier repository audit reported main protection disabled; not changed here.
- No release publication or production signing approval established.

## PR #203 — watchdog second failure and correction

PR: https://github.com/ninjun42215-gif/KindleWake/pull/203

- Base: `qa/regional-interior-validation-watchdog-2026-12-09`
- Head branch: `qa/fix-godot-watchdog-posix-shell-2026-12-09`
- Prior head: `642593b7bc17f256fc80f4670af398419736d945`
- New head after QA correction: `3dddeb9e0f0cb6d2756879c560b1cd1f3637b1e6`
- GitHub PR metadata after update: mergeable=false (requires refreshed inspection/reconciliation).

### Second defect confirmed

Push workflow run https://github.com/ninjun42215-gif/KindleWake/actions/runs/48283731943 failed at the step “Verify Godot 4.2.2”; the actual interior test step was skipped.

The workflow file contained:
`grep -E '^4\\\\.2\\\\.2'`

This was over-escaped for grep -E. A local shell reproduction against `4.2.2.stable` returned exit 1 for the double-backslash expression and exit 0 for the correctly escaped expression `'^4\\.2\\.2'`.

### Correction made

Updated only `.github/workflows/regional-interior-validation-watchdog.yml` on the existing PR #203 branch:
- Corrected the version guard to `grep -E '^4\\.2\\.2'`.
- Retained POSIX `set -eu` (the earlier correction for the container's `/bin/sh`).
- Retained immutable checkout action SHA `11bd71901bbe5b1630ceea73d27597364c9af683`.
- Retained read-only permissions, bounded timeouts and non-cancelling concurrency.

The updated file was fetched back from GitHub and inspected. No workflow run had yet been returned for new commit `3dddeb9e0f0cb6d2756879c560b1cd1f3637b1e6`; therefore the correction is **not yet CI-verified**, and Godot interior validation is still not passed.

A detailed follow-up comment was posted to PR #203 (comment ID 7618124401). No runtime/map files changed.

## PR #205 — actual Android artifact inspected

PR: https://github.com/ninjun42215-gif/KindleWake/pull/205

- Exact head: `781f9aff3ee893e876510f44136cfd59129765e7`
- Exact main base: `13f66ec19476c9af5ed2b5c81af95e4d8a026876`
- Android workflow: https://github.com/ninjun42215-gif/KindleWake/actions/runs/48522487163
- Project Health: https://github.com/ninjun42215-gif/KindleWake/actions/runs/48522487117 (passed)
- Version Sync: https://github.com/ninjun42215-gif/KindleWake/actions/runs/48522487156 (passed)
- YAML Lint: https://github.com/ninjun42215-gif/KindleWake/actions/runs/48522487266 (passed)

Android job inspection:
- Import, 20/20 scene smoke, headless test suites, APK export and artifact upload completed successfully.
- Emulator installation/launch verification failed.
- Release-attachment job was skipped.

Downloaded and inspected test-log artifact #16391979721:
https://github.com/ninjun42215-gif/KindleWake/actions/runs/48522487163/artifacts/16391979721

The actual screenshot (`honor400-emulator.png`) is completely black.

Logcat contains four `SceneShaderGLES3` program-link failures:
`Fragment shader active uniforms exceed GL_MAX_FRAGMENT_UNIFORM_VECTORS (261)`.

Later, ActivityManager reports `com.kindlewake.game` (PID 1851) died and Zygote reports signal 9 (Killed). No matching GDScript parse error or Java `FATAL EXCEPTION` was found in the inspected log. The shader-link failures and process death are both confirmed; the logs do not prove which caused the other.

Build summary:
- Godot 4.2.2 import exit 0.
- 20 scenes loaded, 0 failures.
- Core run_tests exit 0, FAIL 0, SCRIPT ERROR 0, Parse Error 0.
- Campaign lifecycle, merchant UI, title/creator UI and Act V suites exit 0.
- Campaign continuity, dynasty and family development suites exit 0.
- APK export: 65.9 MB; arm64-v8a, armeabi-v7a and x86_64.
- Android permissions requested: none.
- Signature reported valid (CI signing identity).

APK artifact #16393696158:
https://github.com/ninjun42215-gif/KindleWake/actions/runs/48522487163/artifacts/16393696158

- GitHub artifact ZIP size: 65,297,743 bytes.
- GitHub artifact digest: `sha256:4ef7fa63f9f92ab21960419bc18ef68c4d625bfa69c509f687f6c372dad84634`.
- Artifact metadata ties it to exact head `781f9aff3ee893e876510f44136cfd59129765e7`.

The APK is not release-approved because emulator verification failed. It is not a physical-device test or production-signed release.

A follow-up evidence comment was posted to PR #205 (comment ID 7618125162).

## Android reference PR #164

PR: https://github.com/ninjun42215-gif/KindleWake/pull/164

- Exact head: `f6a4fb0b9ce3b653f96d146aef9022bcca558fb2`
- Base: main SHA above.
- Four exact-head workflows were independently fetched and all completed successfully:
  - Android Build #45810983519
  - Project Health #45810983525
  - YAML Lint #45810983616
  - Version Sync #45810983499

Its PR handoff records API 35 Google APIs x86_64 / Pixel 5 emulator installation, Godot activity resume, title/menu screenshot OCR, process liveness and renderer/crash log assertions. This is strong historical CI evidence on that older source head, not a physical handset test and not proof that the newer PR #205 source works. Its candidate artifact was CI-signed, not production-signed.

## Save integrity PR #200

PR: https://github.com/ninjun42215-gif/KindleWake/pull/200

- Head: `eccd9683d99ba09d2524e8be2a1a97bc3bf8455e`
- Base: main.
- Existing exact-head results: Project Health, Version Sync and YAML Lint passed; Android emulator job failed.
- Regression suite recorded 1,013 strict gameplay checks passing on its implementation lineage.
- Fix rejects non-finite numbers in campaign save coordinates and validated numeric dictionaries without schema migration.

No new runtime/save changes were made.

## Regional interior chain

- PR #199 head `c2b01a684e3183f1f1d719a52eac19e135334cb2`, base PR #198's interior parent branch.
- PR #201 head `42b15ecabb9c87586796243d809221016fdf1334`, base PR #199's head.
- PR #202 head `a966e7c836e188dd2260c84671b42acbd671c802`, base PR #201's head.
- PR #203 is stacked on #202.
- Previous #199/#201 interior validation attempts were cancelled; cancellation is not a pass.
- PR #202's original watchdog run failed due POSIX shell rejecting `set -o pipefail`.
- PR #203 then failed its version guard due over-escaping; corrected in new head above, pending rerun.

No visual room walkthrough, compact-phone screenshots or physical Android interior interaction is established.

## Repository health and security

- Branch inventory: 200 names returned over two pages; no claim beyond the returned inventory.
- Open PR search: 62 results.
- Several PRs are intentionally stacked; do not bulk-merge or treat mergeability metadata as approval.
- Main branch protection had previously been reported disabled. Owner-level configuration remains outstanding.
- No secrets were read or exposed.
- PR #202 workflow declares `contents: read`; the corrective PR retains that scope.
- PR #203's checkout action is pinned to immutable SHA.
- No new asset imports or provenance changes in this run.
- No fresh production release or production signing validation.

## Next actions

1. Wait for Actions on #203 new head `3dddeb9e0f0cb6d2756879c560b1cd1f3637b1e6`; verify the Godot version guard succeeds and the interior script actually runs.
2. If no run appears, inspect workflow enablement and trigger behavior; do not infer success from YAML lint.
3. Resolve PR #203 mergeability=false after refreshing both base and head diffs.
4. Diagnose GLES3 uniform-limit failures and signal-9 termination on the newer #205 source tree; use #164's API 35 Google APIs emulator as a comparison, not as a substitute for exact-head testing.
5. Require visible title-screen/menu evidence and sustained process liveness before approving any APK.
6. Complete physical Android touch, save/load, performance, thermal and frame-pacing tests.
7. Finish interior screenshot and entry/NPC/exit walkthrough QA.
8. Have repository owner enable required main checks and confirm production release environment/reviewer configuration.

## Safety / change summary

- Main unchanged.
- One focused workflow guard correction committed to existing QA PR #203 branch.
- Documentation-only QA branch created from main for this report.
- No gameplay/story/map/save/asset changes.
- No merge, force-push, branch deletion, repository-setting mutation, secret access or release publication.
- No physical Android handset test claimed.
