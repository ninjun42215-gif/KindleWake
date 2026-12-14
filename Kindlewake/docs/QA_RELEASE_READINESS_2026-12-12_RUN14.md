# KindleWake QA & Android release-readiness — Run 14 (2026-12-12)

## Executive disposition

**Production release: HOLD.** Fresh inspection confirms main has not advanced since 2026-11-19. The regional-interior watchdog has progressed beyond its POSIX-shell and Godot-version checks, but its actual test now exposes a clean-checkout Godot global-class registration failure. Android APK export succeeds on the latest QA documentation head, but the emulator verification still fails because the app process is no longer present after the launch/wait period. A malformed emulator overlay command also emits shell warnings.

This run made one focused workflow-only correction on the dedicated PR #207 branch: explicitly import the Godot project before invoking the script-based regional interior test. That change is pushed but no Actions run had appeared for its exact commit at the time of this report. No runtime, story, map, save, asset or main-branch files changed.

## Repository snapshot

- Default branch: main.
- Main SHA: `13f66ec19476c9af5ed2b5c81af95e4d8a026876`.
- Latest commit returned: 2026-11-19, “Document local architecture tile atlas production pass”.
- Open PR search returned 62 entries.
- Branch inventory returned 200 names across two pages.
- New active PR discovered: #207, “Fix regional interior watchdog PR trigger coverage”.
- No main update, merge, force-push, branch deletion or repository-setting change performed.
- Prior audit reported main branch protection disabled; this run did not mutate settings.
- No production release or production-signing approval established.

## PR #203 — actual Godot test failure now identified

PR: https://github.com/ninjun42215-gif/KindleWake/pull/203

- Workflow run: https://github.com/ninjun42215-gif/KindleWake/actions/runs/48767937247
- Job ID: `149924345561`.
- Job status: completed, **failure**.
- The POSIX shell step passed.
- Godot version verification passed and reported `4.2.2.stable.official.15073afe3`.
- The actual regression script was invoked, but failed to compile:
  - `res://scripts/world/local_map.gd:26`: `Identifier not found: LocalMap`.
  - The test then reported `Nonexistent function 'load_all' in base 'GDScript'`.
  - The step eventually hit its 10-minute timeout because the script could not load cleanly.
- This is not an interior map-connectivity failure. The test did not reach the assertions.

### Root-cause assessment

The test directly preloads `res://scripts/world/local_map.gd`. That script declares `class_name LocalMap` and refers to `LocalMap.new()` inside its own class body. In the clean headless container, the Godot global-script-class cache has not been generated before the script is run directly. The class identifier is therefore unavailable during compilation.

The repository has historical precedent for clean-first-import/global-class registration fixes: commit `9ac0b8c229337d3ac890403d7d359862359b9e97` (“Remove first-pass Godot global-class registration failures (#135)”), which explicitly includes a clean first Godot import pass.

## PR #207 — focused import/bootstrap correction

PR: https://github.com/ninjun42215-gif/KindleWake/pull/207

- Branch: `qa/watchdog-pr-trigger-coverage-2026-12-12`.
- Before this run, workflow blob SHA: `675ba47c0ae2f1999eced46231eb892befc02834`.
- New commit: `43344e50ccaef3bc9e914f934d0098b2f5e87c93`.
- Changed file: `.github/workflows/regional-interior-validation-watchdog.yml` only.

### Change made

Inserted a separately visible, bounded, fail-fast import step before the test script:

```sh
set -eu
godot --headless --editor --path . --import
```

The subsequent regional interior script step remains unchanged. The existing read-only permissions, immutable checkout pin, POSIX shell and timeout bounds are preserved.

The workflow now has:
- No incorrect PR base-branch filter (PR #207's stated correction).
- Relevant path filters retained.
- POSIX-compatible `set -eu`.
- Fixed-string Godot 4.2.2 version check.
- Explicit headless editor import/class registration before script execution.
- Non-cancelling concurrency grouped by PR number.

### Verification status

At the time of polling, `fetch_commit_workflow_runs` returned no push or pull-request workflow runs for exact commit `43344e50ccaef3bc9e914f934d0098b2f5e87c93`. Therefore the import correction is **not yet CI-verified**. No Godot interior validation pass is claimed. The next run must inspect exact-head runs and logs; if the import command still does not register `LocalMap`, inspect its exit status and editor output before changing the test or increasing timeouts.

A detailed evidence comment was posted to PR #207 (comment ID 7649724043) describing the compile error and required bootstrap step.

## PR #206 — latest Android build inspection

PR: https://github.com/ninjun42215-gif/KindleWake/pull/206

- Exact head recorded in previous handoff: `b335084ea892f56fb8eb1619eb1c4305777dec16`.
- Android Build run: https://github.com/ninjun42215-gif/KindleWake/actions/runs/48768045256
- APK job ID: `149924715546`.
- APK job completed with failure.
- Godot import, headless scene smoke, strict tests and APK export step succeeded.
- APK upload succeeded.
- Emulator installation and launch verification failed.
- Version-tag release attachment job was skipped.

### Android job log evidence

The emulator successfully installed the APK and resolved/launched:
`com.kindlewake.game/com.godot.game.GodotApp`.

The launch command returned `Status: ok`, and the workflow waited 30 seconds. The emulator overlay configuration then emitted warnings because a multiline `cmd overlay enable-exclusive` argument was split into separate shell commands; Android reported `---: inaccessible or not found` and `com.android.systemui: inaccessible or not found`.

The workflow captured diagnostic files, then the process-liveness check failed:
`Kindlewake did not remain running after launcher start`.

This confirms the process-liveness gate failed after launch. The retrieved job-log excerpt does not establish whether the game process died from a renderer fault, memory pressure, or another cause. The malformed overlay invocation is a separate emulator-harness defect and should be fixed without weakening the liveness assertion.

Test-log artifact: https://github.com/ninjun42215-gif/KindleWake/actions/runs/48768045256/artifacts/16514700327

APK artifact provenance is associated with the exact PR #206 head above; it is not release-approved because emulator verification failed. No production signing or physical-device test is claimed.

## Main and workflow evidence

Main push runs returned:
- YAML Lint #48767980556 — success.
- YAML Lint #48522410682 — success.
- Latest main commit remains `13f66ec19476c9af5ed2b5c81af95e4d8a026876`.

This does not establish a mainline gameplay or Android pass. No full Android build pass on current main was found in the returned run set; an older main Android build record #44446304169 failed.

## Other active QA and feature branches

- PR #200 campaign-save finite-number validation: prior exact-head headless suite reported 1,013 strict gameplay checks passing; Android verification remains failed on that PR head. No save-schema migration or runtime change made in this run.
- PRs #199/#201 regional interiors: their authored content still needs successful exact-head Godot validation and visual walkthrough. Earlier cancellation/failure is not a pass.
- PR #164 remains historical evidence of a successful API 35 emulator workflow on its older exact head; it is not proof for the newer source trees.
- PR #203's watchdog branch remains in the regional-interior stack; PR #207 now addresses trigger coverage and clean import bootstrap.
- Asset provenance: the recent main commit records provenance for the original modular local architecture atlas. No new third-party assets were imported in this run.
- Permissions: the watchdog workflow declares `contents: read`; no secrets were read or exposed.

## Next actions

1. Inspect Actions for PR #207 exact head `43344e50ccaef3bc9e914f934d0098b2f5e87c93`.
2. Confirm the headless editor import exits zero and the test can resolve `LocalMap`.
3. Require the entire regional-interior test script to finish with explicit check/failure totals and exit zero.
4. Correct the Android emulator overlay invocation to pass arguments as a single properly quoted command/list; preserve the 30-second liveness check and capture screenshot/logcat.
5. Diagnose renderer/resource and process-exit evidence from the new emulator logcat before attributing causality.
6. Compare the newer Android source tree against PR #164's older successful API 35 emulator configuration.
7. Complete physical-device touch, save/load, frame pacing, thermal and storage tests.
8. Have repository owner enable required main-branch checks and confirm production signing/release environment protections.

## Safety / change summary

- Main unchanged.
- One workflow-only correction committed to existing QA PR #207.
- New report branch is based directly on current main SHA.
- No gameplay, story, map, save, asset, project setting or release-secret changes.
- No merge, force-push, branch deletion, repository-setting mutation or release publication.
- No physical Android handset test claimed.


## Post-publication poll (2026-12-12 18:11 PHT)

After the report commit was created, exact-head workflow runs appeared for PR #207 commit `43344e50ccaef3bc9e914f934d0098b2f5e87c93`:

- Push watchdog #48961815247: in progress; container initialized, checkout and Godot 4.2.2 version check passed; the new “Import project and register global classes” step was still running at the final poll. The interior script step had not started.
- PR watchdog #48961818796: in progress; container initialization was still running at the final poll.
- Push YAML lint #48961815252: success.
- PR YAML lint #48961818822: success.

The new import step is therefore genuinely executing on the exact updated head, but its exit status and the subsequent interior regression result remain pending. No Godot pass is claimed.

PR #208 documentation YAML lint #48961858574 completed successfully. This verifies workflow YAML only; it does not constitute project or Android validation. The PR #208 report branch compares to main as one commit ahead, zero behind, with one documentation file changed.

The PR #207 branch compares to main as 17 commits ahead, zero behind. This is a stacked content branch containing the existing regional-interior data and handoff chain plus watchdog changes; this run changed only the watchdog workflow file on that branch. Do not confuse the branch's cumulative diff against main with the scope of this run.


## Final Run 14 validation update (2026-12-12)

The push-triggered watchdog on PR #207 exact head `43344e50ccaef3bc9e914f934d0098b2f5e87c93` completed successfully:

- Run: https://github.com/ninjun42215-gif/KindleWake/actions/runs/48961815247
- Job ID: `150592524602`, conclusion: success.
- Godot 4.2.2 version check: passed.
- New clean headless editor import/class-registration step: passed.
- Full regional interior test script: passed.
- Exact log summary: `Regional interior checks: 100   Failures: 0`.
- Push YAML lint #48961815252: passed.

This is the first demonstrated successful Godot 4.2.2 regional-interior regression run for this watchdog chain. It confirms the import step resolves the `LocalMap` global-class compile failure in a clean CI container. The test checks map catalogue parsing/connectivity, 15 authored interiors' existence, furniture/timber-floor treatment, authored NPC/service spots, exit doors and specific room-identity glyphs. It is a data/regression test, not a visual room walkthrough.

The separate PR-triggered watchdog run #48961818796 remained in progress at the final poll; it had passed checkout and version verification and was executing the import step. The successful push run is sufficient to establish the exact-head test pass, while the PR-trigger duplicate remains pending.


## Run 15 follow-up verification (2026-12-13)

### PR #207 — both trigger paths now pass

Exact tested workflow head: `43344e50ccaef3bc9e914f934d0098b2f5e87c93`.

- Push-triggered regional watchdog #48961815247: completed **success**.
- Pull-request-triggered regional watchdog #48961818796: completed **success**.
- Push YAML lint #48961815252: completed **success**.
- PR YAML lint #48961818822: completed **success**.

Both watchdog executions completed the Godot 4.2.2 bootstrap/import and full regional-interior regression. The successful push run records `Regional interior checks: 100   Failures: 0`. The exact PR-triggered run also concluded success. This resolves the previous uncertainty about the stacked PR trigger path. The scope remains authored map-data/connectivity regression, not visual walkthrough or device interaction.

### PR #208 — exact-head Android job re-inspected

Exact artifact/source head: `12687e523c415acefee7012705b0601c586f3a37`.

Run: https://github.com/ninjun42215-gif/KindleWake/actions/runs/48961924530

Workflow results:
- Project Health Audit #48961924527 — success.
- Synchronize Project Version #48961924492 — success.
- Workflow YAML Lint #48961924550 — success.
- Build Android APK #48961924530 — failure.

Job inspection shows the APK job's import, scene smoke, strict tests and APK export step succeeded; upload succeeded. Emulator installation succeeded and Android resolved/launched `com.kindlewake.game/com.godot.game.GodotApp` with `Status: ok`. After the 30-second wait, the final `pidof com.kindlewake.game` assertion failed: `Kindlewake did not remain running after launcher start`.

The job log also confirms the overlay setup command is passed as a multiline argument and split into shell commands. Android reports `---: inaccessible or not found` and `com.android.systemui: inaccessible or not found`. This is a test-harness configuration defect. It must be corrected without removing or relaxing the process-liveness assertion.

The log retrieved for this run does not contain sufficient app-side fatal diagnostics to attribute the process disappearance to the overlay warnings, GLES3 shader linking, memory pressure, or another cause. Causality remains undetermined; inspect the uploaded logcat and screenshot artifact before changing renderer settings.

Artifacts:
- APK artifact #16611866385, exact head above, 65,297,759 bytes; GitHub artifact digest `sha256:3580a6c8b67ae3ddf09ae08ae461ba063ec97baa5888575c2e99908e504f3664`.
  https://github.com/ninjun42215-gif/KindleWake/actions/runs/48961924530/artifacts/16611866385
- Diagnostics artifact #16611851816, 105,837 bytes; digest `sha256:e2a481175acbe4dc07e1e105f5914eb5e4eddbc5f41e270cca1af417161a37df`.
  https://github.com/ninjun42215-gif/KindleWake/actions/runs/48961924530/artifacts/16611851816

The APK is a CI candidate only. Emulator liveness failed; it is not release-approved. No production signing or physical-device test is claimed.

### Repository and release disposition

Repository metadata confirms the default branch is `main`, public, and auto-merge is disabled. Main remains at `13f66ec19476c9af5ed2b5c81af95e4d8a026876`. The PR search returned 62 open PRs. This connector inspection did not return a complete branch inventory or current branch-protection settings, so those are not newly asserted here.

No runtime code, game content, maps, saves, assets, repository settings or secrets were changed in this follow-up. No merge, force-push, branch deletion or release publication occurred.

### Next actions

1. Fix the Android emulator overlay configuration at its source (likely the emulator setup action input) so overlay package arguments are supplied in the documented format; keep the 30-second wait and PID liveness gate.
2. Re-run Android on the exact updated commit and inspect the screenshot plus full logcat. Distinguish app crash, OS kill, renderer failure and emulator harness errors before assigning root cause.
3. Keep the APK candidate unapproved until visible title/menu content and sustained process liveness pass.
4. Complete visual walkthroughs of the 15 authored interiors and physical Android touch/save-load/performance testing.
5. Verify current main branch protection through repository settings when an authorized settings inspection is available.



## Core engineering follow-up — 2026-12-14

### PR #207 exact-head watchdog verification completed

The exact PR head remains `43344e50ccaef3bc9e914f934d0098b2f5e87c93`.

Both watchdog triggers have now completed successfully. I independently fetched the latest job-step records:

- Push run [#48961815247](https://github.com/ninjun42215-gif/KindleWake/actions/runs/48961815247), job `150592524602`: success.
- PR-triggered run [#48961818796](https://github.com/ninjun42215-gif/KindleWake/actions/runs/48961818796), job `150592534988`: success.
- Push YAML lint [#48961815252](https://github.com/ninjun42215-gif/KindleWake/actions/runs/48961815252): success.
- The push-run output records `Regional interior checks: 100   Failures: 0`.

Both job records show successful checkout, Godot 4.2.2 verification, clean headless editor import/global-class registration, and completion of the full regional-interior validation step. This closes the exact-head PR-trigger verification gap noted earlier.

This remains headless catalogue/connectivity/content regression evidence. It does not establish visual room walkthroughs, compact-phone readability, touch interaction, or physical Android behavior.

### Documentation and review synchronization

The PR #207 description was updated with the exact head, run IDs, test totals, scope boundary, and stacked-branch dependency warning. PR #208 received a follow-up review comment so its earlier “run pending” timing note is not mistaken for current status.

### Repository snapshot refresh

- Main remains `13f66ec19476c9af5ed2b5c81af95e4d8a026876` (latest main commit: 2026-11-19).
- Open PR search returned 69 open PRs.
- Branch API pagination returned 212 branches (100 + 100 + 12).
- No merge, main write, force-push, branch deletion, settings mutation, or release publication was performed.

### Gameplay integration backlog — current PR metadata

The following focused gameplay PRs remain open, draft, and based directly on current main at the inspected snapshot:

- [PR #170](https://github.com/ninjun42215-gif/KindleWake/pull/170), head `85f5366a197ba3e55a9eecb0aff911f13e0876ed`: lethal rune-status battle turn recovery; 8 commits, 3 files.
- [PR #174](https://github.com/ninjun42215-gif/KindleWake/pull/174), head `4c4400d8565e02d9c6cad23e580c85b7c4c1c263`: equipment enhancement stat scaling with legacy slot-key fallback; 8 commits, 3 files.
- [PR #182](https://github.com/ninjun42215-gif/KindleWake/pull/182), head `ed28b188a189eb1ca2c4c2219bd09898633d8386`: governor intelligence/leadership bonuses; 25 commits, 7 files.

These are existing proposals, not newly implemented or newly certified in this run. Review their exact current diffs and checks before integration. Avoid creating duplicate implementations.

### Remaining release and visual gates

1. Complete visual walkthroughs of all authored interiors at landscape and compact-phone sizes.
2. Verify Android title/menu rendering and sustained process liveness on a current exact-head build.
3. Diagnose the Android process disappearance from screenshot and full logcat evidence; fix malformed overlay argument handling without weakening the liveness assertion.
4. Complete physical-device touch, save/Continue, frame-pacing, thermal and storage tests.
5. Review gameplay PRs #170, #174 and #182 in dependency order and run their strict tests against the integration tree.

**Disposition:** the regional-interior headless regression is now verified at 100 checks / 0 failures on both push and PR trigger paths. Production Android release remains on HOLD; no physical-device pass is claimed.


## Run 11 follow-up — 2026-12-14

### Current repository snapshot
- Main remains `13f66ec19476c9af5ed2b5c81af95e4d8a026876`; the latest commit listing still dates it to 2026-11-19.
- Open PR search returned 62 results.
- Branch search returned 200 names across two pages; additional pagination was not exhausted in this run.
- Current newly active visual PR: [#209 — Give each dungeon a distinct material identity](https://github.com/ninjun42215-gif/KindleWake/pull/209).
- Main remains unchanged; no merge, force-push, branch deletion, repository-setting mutation or release publication occurred.

### Android failure — stronger root-cause evidence
I downloaded and inspected diagnostic artifact [#14493611498](https://github.com/ninjun42215-gif/KindleWake/actions/runs/44446304169/artifacts/14493611498) from main's Android build run [#44446304169](https://github.com/ninjun42215-gif/KindleWake/actions/runs/44446304169). The job completed project import, scene smoke, strict tests, APK export and APK upload, then failed emulator process liveness.

The actual screenshot is a completely black 1368×632 frame. The extracted `android-logcat.txt` records:
- Godot 4.2.2 starts on OpenGL ES 3.0 / GL Compatibility using Google SwiftShader.
- Warning: `rendering/limits/global_shader_variables/buffer_size` exceeds the device maximum uniform buffer size of 16384.
- `SceneShaderGLES3: Program linking failed`.
- `Fragment shader active uniforms exceed GL_MAX_FRAGMENT_UNIFORM_VECTORS (261)`.
- Godot reports that the shader failed to compile and could not be bound.
- Immediately afterward `GodotActivity` logs `Destroying Godot app...` and `Force quitting Godot instance`; ActivityManager records the KindleWake process dying.
- The workflow's final `pidof com.kindlewake.game` assertion then fails.

This is stronger evidence than the earlier overlay-command hypothesis. The malformed `cmd overlay enable-exclusive` invocation is a separate emulator-runner warning; do not attribute the app-side shader-link failure to it. The exact shader/global-variable source still needs auditing before changing limits or renderer settings.

Created [Issue #211](https://github.com/ninjun42215-gif/KindleWake/issues/211) with the reproduced evidence, artifact link, required investigation and acceptance criteria. No renderer workaround was applied.

### New dungeon visual PR #209
- [PR #209](https://github.com/ninjun42215-gif/KindleWake/pull/209) introduces ten deterministic dungeon material palettes and a Godot regression workflow.
- Branch `art/dungeon-floor-identity-2026-12-14` compares to main as 18 commits ahead / 0 behind.
- Its declared parent is the settlement architecture branch at `38f7ebeef8561563ce3348a479e4e0edfaa16a8f`; comparison against that exact parent is 7 commits ahead / 0 behind.
- Changed files include the new palette helper, the existing local-map renderer, strict test suite, workflow and handoff. No story/map geometry/save schema is described as changed.
- Workflow YAML lint [#49230051594](https://github.com/ninjun42215-gif/KindleWake/actions/runs/49230051594) is recorded as passed in the visual handoff. The exact-head Godot run was not found in the available run listing when inspected. Do not claim GDScript or strict suite success until the workflow actually runs on the branch head.
- Screenshots, 3 viewport sizes, dungeon entry/exit walkthroughs, frame-time and physical Android checks remain outstanding. Keep the child PR stacked; do not merge it directly to main without its parent chain.

### README checkpoint correction
The README contained two stale blocks labeled authoritative/current main, with old SHAs `8a1f9e...` and `496f6c...`. Opened [PR #210](https://github.com/ninjun42215-gif/KindleWake/pull/210) from dedicated branch `qa/readme-checkpoint-consistency-2026-12-14`, based on current main. It marks both old snapshots and their APK/build details as historical and identifies current main as `13f66ec19476c9af5ed2b5c81af95e4d8a026876`.
- Exact PR head: `07b7e90850f84d5af89a98945e17e6a921db674e`.
- Push YAML lint [#49266976072](https://github.com/ninjun42215-gif/KindleWake/actions/runs/49266976072): passed.
- PR YAML lint [#49266990899](https://github.com/ninjun42215-gif/KindleWake/actions/runs/49266990899): passed.
- Version Sync [#49266990817](https://github.com/ninjun42215-gif/KindleWake/actions/runs/49266990817): passed.
- Project Health [#49266990787](https://github.com/ninjun42215-gif/KindleWake/actions/runs/49266990787) and Android Build [#49266990790](https://github.com/ninjun42215-gif/KindleWake/actions/runs/49266990790) were still running at final poll. The Android run must not be treated as a new APK or runtime pass until its exact-head result is available.

### Workflow and permission observations
- Main Android workflow source is `.github/workflows/build-apk.yml`, blob `7f5ef9251ae0580791f5049637a4004dcb08630e`. It declares top-level and APK-job `contents: read`; only the tag-release job receives `contents: write`. This is least-privilege separation for the release attachment job.
- The emulator action invocation remains a mutable `@v2` tag, as do several build actions (`checkout@v4`, `setup-python@v5`, cache/upload @v4). Pinning all third-party actions to reviewed immutable SHAs remains a supply-chain hardening item; do this in a focused workflow PR with compatibility checks.
- Asset provenance ledger on main, blob `fe6bd75509af73b347cd0dbb37493439faa79ded`, lists the runtime-used Quaternius CC0 subset, Zerie permitted Soldier/Orc subset and original project-authored art as verified. Legacy voxel-building PNGs, LimeZu free pack and MountainRocks are explicitly unused; do not reintroduce without licence review.
- Main README's historical asset/CI claims are now marked historical by PR #210; the current asset ledger was read directly from main.

### Remaining release gates
1. Audit the global shader-variable inventory and identify the material/specialization exceeding the GLES3 uniform limit; preserve all game rendering features.
2. Rebuild exact corrected source and require visible title/menu screenshot plus sustained process liveness.
3. Correct the emulator-runner overlay argument separately without weakening liveness checks.
4. Run PR #209's exact-head Godot 4.2.2 workflow; then visually inspect all ten dungeon palettes at 1280×720, 720×1280 and 360×640.
5. Reconcile the dungeon PR's parent settlement architecture branch before integration.
6. Complete physical Android touch, pause/resume, save/load, thermal, storage and frame-pacing checks.
7. Keep release signing and publication gated; no physical handset or production-signed APK is verified.

### Safety
No game runtime, story, map geometry, save data/schema, battle definitions, asset content, Android permissions or signing configuration was changed by QA in this run. README-only change is isolated in PR #210. No merge, force-push, branch deletion, repository-setting mutation, secret access or release publication.
