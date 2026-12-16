# KindleWake QA & Android release-readiness — Run 16 (2026-12-15)

## Executive disposition

**Production release: HOLD.** The current dungeon-art PR reaches the full Godot 4.2.2 regression suite, and its new dungeon-specific checks pass. The suite nevertheless fails two stale source-string assertions inherited from the regional-settlement architecture parent. A narrowly scoped test-only correction is now proposed in PR #212. Android GLES3 startup remains an independent release blocker under issue #211.

## Repository snapshot

- Default branch: `main`.
- Main SHA: `13f66ec19476c9af5ed2b5c81af95e4d8a026876`.
- Main commit date: 2026-11-19.
- Repository metadata last push: `2026-12-15T10:26:21Z`.
- Open PR search returned 70 entries.
- Branch search completed across three pages: 215 branch refs.
- GitHub releases endpoint returned an empty list; no published release found.
- Repository metadata reports auto-merge disabled.
- No main update, merge, force-push, branch deletion or repository-setting change performed.

## PR #209 — dungeon environment validation

- PR: https://github.com/ninjun42215-gif/KindleWake/pull/209
- Exact head: `55fd338c2ad35fd7172cebd766370206b68ae1dd`.
- Base: `art/regional-settlement-architecture-style-2026-11-20` at `38f7ebeef8561563ce3348a479e4e0edfaa16a8f`.
- [Godot validation run #49482817577](https://github.com/ninjun42215-gif/KindleWake/actions/runs/49482817577): **failed** after clean Godot 4.2.2 import and strict test execution.
- [YAML lint #49482817661](https://github.com/ninjun42215-gif/KindleWake/actions/runs/49482817661): passed.
- Full suite ended `Checks: 1038 Failures: 2`.
- Dungeon-specific checks passed: all ten authored dungeon IDs have distinct palettes, remain separate from settlement palettes, and are integrated by the LocalMap renderer.
- Two failing assertions are inherited parent checks: `clay and slate roofs select four deterministic variants` and `town facades select eight deterministic variants`.
- Source inspection confirms the renderer intentionally changed to location-seeded `architecture_h` expressions, while the assertions still search for the previous coordinate-only `h` expressions. This is a stale test expectation, not a demonstrated dungeon runtime failure.
- PR #209 remains draft. Keep it stacked on the settlement-architecture parent; do not merge it directly to main.

## QA correction PR #212

- PR: https://github.com/ninjun42215-gif/KindleWake/pull/212
- Branch: `qa/regional-architecture-test-expectations-2026-12-15`.
- Exact commit: `d764da2c3238fd5d38a798ab393c399229e34098`.
- Base: `art/regional-settlement-architecture-style-2026-11-20` at `38f7ebeef8561563ce3348a479e4e0edfaa16a8f`.
- Changes only two expected source expressions in `Kindlewake/tests/run_tests.gd`.
- [PR YAML lint #49518512218](https://github.com/ninjun42215-gif/KindleWake/actions/runs/49518512218): passed.
- No Godot exact-head pass is yet available for #212. The main-branch project-health workflow targets PRs to main and feature/workflow pushes; the parent art branch does not contain the child dungeon workflow. Do not infer a Godot pass from YAML lint.
- Findings were posted to PR #169 and PR #209.

## Android release blocker — issue #211

- Issue: https://github.com/ninjun42215-gif/KindleWake/issues/211 remains open.
- The diagnostic evidence previously recorded shows Godot 4.2.2 GL Compatibility / GLES3 shader-link failures on the API 35 SwiftShader emulator, followed by GodotActivity destruction and process exit.
- No renderer fix or successful Android runtime verification was found in this run.
- [Android Build #49267102055](https://github.com/ninjun42215-gif/KindleWake/actions/runs/49267102055), source `41d4e345842aca2603e6f6b6c9eb0dc9f0385885`: project import, scene smoke, strict tests, APK export/upload, emulator boot/install and activity launch passed; process-liveness verification failed.
- This run produced no new APK. Prior artifacts are not evidence of a current source build.
- No physical Android handset test is available; no production-signed APK is approved.

## Workflow, branch and security review

- Main workflow inventory includes project health, Android build, release publishing, workflow lint, version sync, safe auto-merge, safe branch integration, manual backup and source handoff.
- Workflow lint on #212 passed. No GDScript/runtime test pass is claimed for #212.
- Repository metadata reports `allow_auto_merge=false`.
- Branch search completed at 215 refs. PR search returned 70 open results.
- Branch-protection/ruleset settings were not verified in this run.
- No secrets were requested, read or exposed.
- No changes to gameplay, story, maps, save data, Android renderer or assets were made by this QA run.

## Required next actions

1. Integrate/review the two-assertion correction in #212 and run the complete Godot suite on the resulting exact parent/child tree.
2. Keep #209 draft until exact-head Godot validation succeeds; then inspect editor screenshots and dungeon entry/exit flows.
3. Investigate the GLES3 global shader-variable/uniform overflow in #211 without removing GL Compatibility or stripping effects.
4. Fix the separate emulator overlay shell invocation without weakening the process-liveness check.
5. Produce a new APK only after renderer correction; verify screenshot, process survival and exact source SHA.
6. Perform physical-device touch, save/load, pause/resume, memory and frame-pacing tests before release approval.

## Safety and final status

No merge, force-push, branch deletion, repository-setting change or main-branch write was performed. No production release is approved.
