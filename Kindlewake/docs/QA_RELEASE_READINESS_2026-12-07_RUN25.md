# QA Release Readiness — Run 25 (2026-12-07)

## Live repository snapshot
- Default branch latest commit remains `13f66ec19476c9af5ed2b5c81af95e4d8a026876`, dated 2026-11-19T02:42:49Z. Latest-commit search returned the same SHA as newest repository commit.
- Open PR search returned 62 open results; newest updated PRs include #200, #172, #201, #199 and #186.
- Branch search returned 200 branch names over two pages, with no additional cursor on page two; this is not a full inventory beyond the API's search scope.
- No new main-branch gameplay/Android validation was found. The main-commit workflow query returned historical YAML-lint runs; latest listed was #47471394086 success. Do not treat YAML lint as full project validation.
- Prior Run 20 metadata inspection reported main protection disabled. This execution did not re-query the protection endpoint; owner action remains outstanding.

## PR #200 — finite campaign-save numbers
- Current PR head: `eccd9683d99ba09d2524e8be2a1a97bc3bf8455e`; base main `13f66ec19476c9af5ed2b5c81af95e4d8a026876`.
- Compare reports 2 commits ahead / 0 behind. Changed files: `Kindlewake/scripts/core/region_save_state.gd`, `Kindlewake/tests/run_tests.gd`, and new engineering handoff.
- PR description reports exact implementation commit `1a218933fc7e57691b97a341f4d5d318c16b43bc` with four workflows successful for that implementation commit; the later head update is described as handoff-only. The current-head workflow query returned the Android failure #47601865339 and successful YAML #47601865384, Version Sync #47601865350 and Project Health #47601865361.
- Android job #145931669260: project check/import, 20/20 scenes, 1,013 strict tests and APK export/upload completed successfully; emulator launch/liveness step failed. This is not an Android pass.
- Diagnostic artifact #15967324157 was previously inspected in Run 24: black 1368x632 screenshot; four SceneShaderGLES3 link failures due fragment uniforms above reported limit 261; global shader-variable buffer warning above 16,384 bytes; process PID 1831 later exited with signal 9. No fatal Java exception or GDScript parse error in inspected log. Renderer failure and process termination are confirmed; causal relationship is not proven.
- Emulator harness has malformed multiline `cmd overlay enable-exclusive` invocation, causing shell to interpret separator/output lines as commands. Fix independently; it does not explain the process death by itself.
- APK artifact #15967571303 ZIP SHA-256: `20024322583ee5d94cf116265b1e8184c18b0d679413c61c66351b910a299539`. It was built from PR workflow before emulator failure; it is a failed-test candidate, not release-approved. No independently computed inner APK digest is available.
- Preserve draft status until a fresh exact-head run passes visible-screen validation and liveness. Do not equate successful APK export or `am start Status: ok` with runtime readiness.

## PR #201 — Redwater Seed Store
- Head: `42b15ecabb9c87586796243d809221016fdf1334`; stacked on #199.
- YAML Lint #47490057367: success.
- Regional Interior Content Validation #47490057369: still in_progress at latest query. No pass claimed.
- PR #199 head `c2b01a684e3183f1f1d719a52eac19e135334cb2`; parent-chain integration and authored room walkthroughs remain outstanding.

## PR #198 — Android launcher PNG export correction
- Head: `bc97afc4c1c79e2b19301c56eae5f8b4141cdd18`.
- YAML lint #47050076800: success.
- No exact-head Godot Android export, fresh APK or emulator evidence was returned. Remains unverified and stacked on #189.

## PR #172 QA handoff
- Existing QA branch: `qa/project-health-audit-doc-consistency-2026-11-21`, previously recorded head `2a5e87cb52cb3832599943754300279ce7d423e1`, 34 ahead / 0 behind main at last compare.
- This report is being added to that dedicated documentation branch; inspect resulting commit and CI before claiming documentation validation.

## Required next actions
1. Investigate GLES3 shader resource-limit failures and process exit on a renderer configuration representative of target Android devices.
2. Fix malformed overlay shell command construction and retain strict emulator failure handling.
3. Require visible title/menu screenshot assertions plus sustained process liveness; later add real touch/menu interaction.
4. Finish #199/#201 map validation and capture compact-phone screenshots.
5. Run exact-tree Godot Android export and fresh APK verification for #198.
6. Ask repository owner to enable main protection and require health, gameplay and Android checks. Prior public metadata inspection reported protection disabled; this run did not change settings.
7. Perform physical-device testing and production signing review before any release.

## Safety and disposition
No merge, force-push, branch deletion, repository-setting change, secret access, physical-device test or production publication occurred. No runtime game code was changed by QA in this run. Keep affected PRs draft pending their outstanding integration and release gates.
