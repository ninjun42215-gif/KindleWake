# KindleWake QA & Android Release Readiness — Run 11

Date: 2026-12-09 (Asia/Manila)

## Repository snapshot

- Repository: https://github.com/ninjun42215-gif/KindleWake
- Default branch: `main`
- Latest main commit observed: `13f66ec19476c9af5ed2b5c81af95e4d8a026876` (2026-11-19)
- Repository metadata: public; linked GitHub permission reports admin/push access; auto-merge disabled.
- Open PR search returned more than 60 results; first page includes current active work #201, #202, #200, #164, #172 and the new #203. This is a search page, not a complete PR inventory.
- Branch search returned 100 names with a continuation cursor; inventory is partial.
- Main protection was previously reported disabled; this run did not query a protection endpoint and did not change settings.
- Recent commit search again returns main SHA as newest repository commit. Main has not advanced in the retrieved commit history.

## New finding: regional-interior watchdog shell failure

PR #202 introduced a bounded, non-cancelling Godot 4.2.2 validation workflow. Its first exact-head run:
- Run: https://github.com/ninjun42215-gif/KindleWake/actions/runs/48246076312
- PR #202 head at run: `a966e7c836e188dd2260c84671b42acbd671c802`
- Merge ref checked out by Actions: `4a4f6f971c00ba6ec1ec1ed961eb6b5eaee6b15d`
- Job setup, container initialization, checkout and Godot version verification succeeded.
- Test step failed before Godot was invoked with: `/bin/sh: 1: set: Illegal option -o pipefail`.

Root cause is confirmed: the container action runs the step using POSIX `sh`, while the workflow used Bash-only `pipefail`. This is a workflow portability defect, not a map-test failure.

### Corrective PR #203

- PR: https://github.com/ninjun42215-gif/KindleWake/pull/203
- Branch: `qa/fix-godot-watchdog-posix-shell-2026-12-09`
- Latest commit at report time: `642593b7bc17f256fc80f4670af398419736d945`
- Parent PR #202 head: `a966e7c836e188dd2260c84671b42acbd671c802`
- Changes: `set -euo pipefail` replaced with POSIX-compatible `set -eu`; checkout action pinned to immutable v4.2.2 commit `11bd71901bbe5b1630ceea73d27597364c9af683`; watchdog push trigger includes the fix branch.
- PR #203 remains draft. At the latest poll, YAML Lint run #48283744098 was in progress. No test pass is claimed.

QA comments were posted to PR #202 (comment 7548355397) and PR #201 (comment 7548356084). PR #201's interior validation remains unverified until the actual Godot regression script completes.

## Android: independent exact-head result on PR #164

The current PR #164 head is `f6a4fb0b9ce3b653f96d146aef9022bcca558fb2`. Its four exact-head workflows are recorded successful:
- Android Build #45810983519
- Project Health #45810983525
- YAML Lint #45810983616
- Version Sync #45810983499

The Android job's steps all completed successfully, including Godot import/tests/export, APK upload, API 35 Google APIs x86_64 emulator install/launch, OCR/title-menu visibility checks, renderer/crash log checks and diagnostic upload. The PR handoff records 1,009 strict gameplay checks, 20/20 scenes, OCR matches for title/menu content, and no matched shader-link, GL uniform-limit, fatal exception, fatal signal, script error or parse-error patterns.

Artifacts:
- APK #15114535341, ZIP SHA-256 `603b5425cb40dfd70ea396f636d1a99390931885c941060b89b692a385e342a0`, linked by GitHub metadata to exact head `f6a4fb0b9ce3b653f96d146aef9022bcca558fb2`.
- Test logs #15112392796, ZIP SHA-256 `9c7eb6ce91ffa4bbf6714c73664905289564d47dbc6c1d67bbbb7204b874fc5f`.

This is meaningful CI emulator evidence and corrects earlier broad statements that no current emulator visual check had succeeded. It remains a CI/test-signed candidate, not production-signed and not physically tested. It does not prove all vendor GPUs or real-phone touch, frame pacing, thermal or memory behavior.

## Campaign-save validation PR #200

Current head: `eccd9683d99ba09d2524e8be2a1a97bc3bf8455e`.

Exact-head runs:
- Project Health #47601865361 — success.
- Version Sync #47601865350 — success.
- YAML Lint #47601865384 — success.
- Android Build #47601865339 — failure.

The Android job successfully imported, ran headless tests and exported/uploaded an APK, but emulator verification failed. Log shows successful install and activity launch, followed by process-liveness failure. The test harness also emits multiline Android overlay-command warnings. Earlier diagnostic artifacts on this branch recorded a black screenshot, GLES3 shader-link/uniform-limit errors and signal-9 process termination. The direct causal relation between shader failures and signal 9 is not established.

Artifacts:
- APK #15967571303 (not release-approved).
- Diagnostics #15967324157.
- Prior APK ZIP digest recorded in PR #200: `20024322583ee5d94cf116265b1e8184c18b0d679413c61c66351b910a299539`.

Do not treat APK export as Android runtime success.

## Regional interior PRs

- PR #199: head `c2b01a684e3183f1f1d719a52eac19e135334cb2`; previous validation run #47283051187 was cancelled.
- PR #201: head `42b15ecabb9c87586796243d809221016fdf1334`; validation run #47490057369 was cancelled. YAML lint #47490057367 passed.
- PR #202's first independent watchdog attempt failed due to shell syntax before test execution.
- PR #203 now corrects that workflow failure; exact-head YAML lint was still in progress at last poll.

No regional-interior Godot test is currently claimed as passed.

## Additional observations

- PR #164 remains draft and mergeable according to the fetched PR metadata; it is stacked against main at 22 commits ahead / 0 behind according to its body. Do not merge automatically.
- PR #200 remains draft and mergeable; it is 2 commits ahead / 0 behind main according to its body.
- PR #201 is stacked on PR #199; review the dependency chain in order.
- The watchdog uses read-only `contents: read` permission and bounded job/step timeouts.
- The new workflow initially used mutable `actions/checkout@v4`; PR #203 pins its exact action commit.
- GitHub Actions logs show Node.js 20 deprecation warnings for several v4/v5 actions; track compatibility but do not mistake these warnings for the current test failure.
- No secrets were read or exposed.
- No repository settings changed.

## Actions performed this run

- Inspected repository metadata, recent commits, first page of open PRs, 100 branch names and current PR heads/diffs for #202, #201, #200, #164 and #172.
- Inspected exact-head workflow runs, failed job steps and raw logs.
- Created dedicated corrective branch and draft PR #203.
- Posted root-cause comments on PRs #202 and #201.
- No runtime/gameplay/map/save code modified.
- No merge, force-push, branch deletion, main write, repository-setting change or release publication.

## Remaining gates

1. Obtain exact-head YAML lint result for PR #203.
2. Obtain a successful run where the unchanged Godot regional-interior test actually executes and exits zero.
3. Capture Godot editor screenshots and perform room entry/NPC/exit walkthroughs.
4. Keep PR #164's successful emulator evidence separate from physical-device approval; test a real Android phone before production.
5. Investigate PR #200's legacy emulator failure and overlay harness independently; compare against PR #164's stronger Google APIs/OCR gate.
6. Verify launcher PNG export PR #198 on its exact final tree.
7. Review release signing/environment protection and enable main branch protection through owner-controlled settings.
8. Do not merge any PR automatically.

## Release disposition

**HOLD for production.** PR #164 demonstrates a successful exact-head API 35 Google APIs emulator smoke and visible title/menu OCR, but physical-device verification and production signing/review remain outstanding. The regional interior validation remains blocked by a newly diagnosed shell portability issue now under correction in PR #203.
