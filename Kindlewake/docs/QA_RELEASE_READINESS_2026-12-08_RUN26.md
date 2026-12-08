# QA Release Readiness — Run 26 (2026-12-08)

## Scope and source refs

- Repository: https://github.com/ninjun42215-gif/KindleWake
- Main SHA observed in current PR handoff metadata: `13f66ec19476c9af5ed2b5c81af95e4d8a026876`.
- Main workflow history queried for that SHA (push event): latest returned record is Workflow YAML Lint run [#47471394086](https://github.com/ninjun42215-gif/KindleWake/actions/runs/47471394086), completed successfully. This is YAML-only evidence, not a mainline gameplay or Android pass.
- Open PR search returned 62+ records; branch search returned a first page of 100 and a continuation cursor. Inventory is therefore not exhaustive.
- No merge, force-push, branch deletion, repository-setting change, secret access or release publication performed.

## PR #200 — finite campaign-save numbers

Current PR metadata still identifies head `eccd9683d99ba09d2524e8be2a1a97bc3bf8455e`, base main. Exact-head workflow lookup confirms:
- [Project Health #47601865361](https://github.com/ninjun42215-gif/KindleWake/actions/runs/47601865361): success.
- [Version Sync #47601865350](https://github.com/ninjun42215-gif/KindleWake/actions/runs/47601865350): success.
- [Workflow YAML Lint #47601865384](https://github.com/ninjun42215-gif/KindleWake/actions/runs/47601865384): success.
- [Android Build #47601865339](https://github.com/ninjun42215-gif/KindleWake/actions/runs/47601865339): failure.

Android job breakdown: Godot import/headless scene smoke/strict tests/APK export and APK upload all succeeded; emulator install/launch step failed. Release-attachment step was skipped. Artifact API confirms APK artifact #15967571303 is attached to the exact head SHA above, ZIP size 65,297,844 bytes, GitHub digest `sha256:20024322583ee5d94cf116265b1e8184c18b0d679413c61c66351b910a299539`. Diagnostic artifact #15967324157 is also tied to that exact head. This confirms artifact provenance, not a usable app or visual pass.

The PR description records 1,013 strict gameplay checks, 20/20 scenes, campaign continuity and Chronicle suites. The emulator failure is the release gate; previous inspection of diagnostic contents recorded a black screenshot, GLES3 fragment-uniform link failures, and process exit signal 9. The causal relationship between shader failures and signal 9 is not proven. The emulator harness's malformed multiline overlay command is a separate issue.

## Regional interior PRs

- [PR #199](https://github.com/ninjun42215-gif/KindleWake/pull/199), head documented as `c2b01a684e3183f1f1d719a52eac19e135334cb2`, is stacked on #186. Its exact-head runs: YAML lint [#47283051195](https://github.com/ninjun42215-gif/KindleWake/actions/runs/47283051195) passed; Regional Interior Content Validation [#47283051187](https://github.com/ninjun42215-gif/KindleWake/actions/runs/47283051187) was still in progress at inspection. Job step 5, "Validate all authored map connectivity and room dressing", remained in progress. No Godot pass claimed.
- [PR #201](https://github.com/ninjun42215-gif/KindleWake/pull/201) remains stacked on #199. Its current PR description requires exact-head workflow status inspection; earlier validation run [#47490057369](https://github.com/ninjun42215-gif/KindleWake/actions/runs/47490057369) was still in progress at the last directly inspected job poll. Do not infer completion from PR update timestamps.
- Both PRs remain draft. Landscape/compact-phone screenshots, touch walkthroughs and physical-device review remain outstanding.

## Android release workflow and launcher assets

- [PR #164](https://github.com/ninjun42215-gif/KindleWake/pull/164) remains draft. Its PR description records a previously successful API 35 Google APIs emulator/OCR run on a superseded head; do not treat that as current-head verification. It also documents candidate-only routine builds and scoped production permissions. No fresh exact-head Android run was established in this run.
- [PR #198](https://github.com/ninjun42215-gif/KindleWake/pull/198) remains draft and stacked on #189. Its stated PNG preset correction has YAML-only evidence; exact-head Godot Android export, fresh APK, emulator screenshot and physical-device checks remain unverified.
- Main branch protection was previously observed disabled in PR #164's recorded audit. This run did not alter settings or independently refresh the protection endpoint.
- Production signing secret presence/reviewer rules remain unverified; no secret values were read.

## QA documentation PR

[PR #172](https://github.com/ninjun42215-gif/KindleWake/pull/172) remains draft, documentation-only. Its metadata records branch `qa/project-health-audit-doc-consistency-2026-11-21` and prior head `2a5e87cb52cb3832599943754300279ce7d423e1`; this report is added as a new file on that branch. Exact-head CI for this new documentation commit must be checked after push. No CI result is pre-claimed.

## Disposition and next actions

1. Fix and rerun Android emulator verification; require a visible title/menu screenshot and sustained process liveness, not just APK export.
2. Diagnose GLES3 uniform-limit errors separately from signal-9 termination.
3. Correct the emulator overlay command construction.
4. Poll #199/#201 exact-head interior validation to completion; then obtain visual and touch QA.
5. Run exact combined-tree Godot Android export for #198 after its parent #189 is reviewed.
6. Ask repository owner to enable main branch protection and require the relevant checks.
7. Complete physical-device touch, save/load, pause/resume, performance and thermal testing before production signing.

**Release status: HOLD.** No physical Android handset test or production release is claimed.
