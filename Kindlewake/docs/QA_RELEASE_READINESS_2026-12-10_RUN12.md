# QA and Android release-readiness — 2026-12-10 Run 12

## Repository snapshot

- Default branch: main
- Main SHA observed: 13f66ec19476c9af5ed2b5c81af95e4d8a026876 (latest commit dated 2026-11-19).
- Open PR search returned 62 open PRs.
- Branch inventory: 200 branch names across two pages (100 per page).
- No merge, force-push, branch deletion, repository-setting mutation, or secret access was performed.
- Mainline full gameplay/Android checks were not established by this run.

## PR #203 — POSIX shell correction

PR: https://github.com/ninjun42215-gif/KindleWake/pull/203

The PR description identifies correction commit 1f4feb248a13da75e9acc94a7c4a76698c0a612f and parent PR #202 head a966e7c836e188dd2260c84671b42acbd671c802.

Confirmed original failure: workflow run [#48246076312](https://github.com/ninjun42215-gif/KindleWake/actions/runs/48246076312) failed at “Validate complete location catalogue and authored interiors”; job steps show /bin/sh rejected the pipefail option before Godot test execution.

Correction changes the container shell setup to POSIX set -eu and pins checkout to 11bd71901bbe5b1630ceea73d27597364c9af683.

Exact correction-commit lint:
- [Push YAML lint #48283688357](https://github.com/ninjun42215-gif/KindleWake/actions/runs/48283688357): success.
- [PR YAML lint #48283712633](https://github.com/ninjun42215-gif/KindleWake/actions/runs/48283712633): success.

Important limitation: both exact correction-commit runs contained only the YAML lint workflow. No corrected watchdog/Godot validation run was returned. Therefore the shell fix is syntax-reviewed but not runtime-verified.

Further trigger review: .github/workflows/regional-interior-validation-watchdog.yml has a pull_request base-branch filter targeting only art/redwater-seed-store-interior-2026-12-05. Ensure the stacked corrective PR and intended branch can actually trigger a test of the corrected workflow. QA comment posted to PR #203 (comment ID 7582530769) requesting an exact-tree execution and verification of the Godot version guard. No Godot pass is claimed.

## Regional interior PRs

- [PR #199](https://github.com/ninjun42215-gif/KindleWake/pull/199): 14 existing interiors; prior validation run [#47283051187](https://github.com/ninjun42215-gif/KindleWake/actions/runs/47283051187) was cancelled, not passed.
- [PR #201](https://github.com/ninjun42215-gif/KindleWake/pull/201): Redwater Seed Store; YAML lint [#47490057367](https://github.com/ninjun42215-gif/KindleWake/actions/runs/47490057367) passed, but interior validation [#47490057369](https://github.com/ninjun42215-gif/KindleWake/actions/runs/47490057369) was cancelled during the actual test step.
- [PR #202](https://github.com/ninjun42215-gif/KindleWake/pull/202): watchdog introduction; original run #48246076312 failed before Godot invocation due to shell incompatibility.
- No authored-interior Godot regression is currently confirmed passing.

## Save integrity — PR #200

[PR #200](https://github.com/ninjun42215-gif/KindleWake/pull/200), head eccd9683d99ba09d2524e8be2a1a97bc3bf8455e.

Exact-head workflows from 2026-12-07:
- Project Health #47601865361: success.
- Version Sync #47601865350: success.
- YAML Lint #47601865384: success.
- Android Build #47601865339: failure.

The numeric validator rejects NaN and infinite values; the reported 1,013 strict gameplay checks passed. Android emulator verification failed after APK export. Previous diagnostic inspection documented a black screenshot, GLES3 shader-link/uniform-limit errors and signal-9 process termination. Renderer errors and process termination were observed; causality between them remains unproven. The APK is not approved for release.

## Android workflow reference — PR #164

[PR #164](https://github.com/ninjun42215-gif/KindleWake/pull/164) remains draft and unmerged. Its documented head is f6a4fb0b9ce3b653f96d146aef9022bcca558fb2.

Historical exact-head workflows (2026-11-26) all succeeded:
- Android Build #45810983519.
- Project Health #45810983525.
- YAML Lint #45810983616.
- Version Sync #45810983499.

The Android job included API 35 Google APIs x86_64 emulator install/launch, screenshot OCR and logcat assertions. PR description records visible title/menu OCR, inspected screenshot, and no matching renderer/fatal-script errors. Artifact #15114535341 has documented ZIP SHA-256 603b5425cb40dfd70ea396f636d1a99390931885c941060b89b692a385e342a0; the PR also records an independently calculated inner APK hash. This is CI emulator evidence, not physical-device testing, and the artifact is not production-signed.

## Branch and workflow governance

- First and second branch-search pages each returned 100 branches.
- Main protection was previously reported disabled; no settings change was attempted. Recheck owner-side branch protection/rulesets before relying on required checks.
- No repository secrets were read. Presence/configuration of production signing secrets and protected-environment reviewers remains unverified.
- PR #164 documents candidate-only routine builds and least-privilege production publishing, but human review and a fresh exact-head validation remain required.

## Release disposition

**HOLD — no production APK approved.**

Remaining gates:
1. Execute the corrected PR #203 watchdog on the exact correction tree and confirm Godot test exits zero.
2. Complete #199/#201 interior validation and visual walkthroughs.
3. Reconcile #200 Android black-screen/process failure against #164's stronger emulator configuration.
4. Verify launcher PNG export on its exact current tree.
5. Perform physical Android touch, save/load, frame-pacing, memory and thermal tests.
6. Confirm production signing, protected release environment and branch protection.

No runtime/gameplay/map/save/asset changes were made by this QA run. No APK was built or reused in this run. No physical handset test was performed.
