# KindleWake QA Release Readiness — Run 23
Date: 2026-12-05

## Baseline
- Main: `13f66ec19476c9af5ed2b5c81af95e4d8a026876` (unchanged during this run)
- QA branch: `qa/project-health-audit-doc-consistency-2026-11-21`
- QA branch head before this report: `0862f6d0169a9fd3c422522196aeee854e44428f`
- Main compare for PR #200: 1 ahead / 0 behind.
- No merge, force-push, branch deletion, repository-setting change, secret access, or production release.

## New security/integrity finding — PR #200
PR: https://github.com/ninjun42215-gif/KindleWake/pull/200
Branch: `fix/campaign-save-finite-number-validation-2026-12-05`
Exact head: `1a218933fc7e57691b97a341f4d5d318c16b43bc`

Root cause: `RegionSaveState._is_number()` previously accepted all INT and FLOAT Variants, including NaN and positive/negative infinity. A checksum-valid schema-4 payload could therefore pass validation with non-finite active/per-region world coordinates or numeric character data. The patch accepts integers and finite floats only, and adds four focused regression assertions. No save-schema bump or migration is introduced.

Exact-head GitHub Actions:
- Android Build #47471428167 — success.
- Version Sync #47471428187 — success.
- Project Health #47471428209 — success.
- Workflow YAML Lint #47471428181 — success.

Android Build job #145520655304:
- Godot 4.2.2 import/build step completed successfully.
- Scene smoke: 20 loaded, 0 failures.
- Strict suite: 1,013 checks, 0 failures (includes four new non-finite-value regressions).
- Campaign lifecycle, Merchant UI, Title/Creator UI, Act V, Campaign Continuity (70), Chronicle Dynasty (39), Chronicle Family Development (19): 0 failures.
- Balance report ran (30 AI-vs-AI battles per scenario); this report does not substitute for human balance review.
- Android emulator install and launcher start returned Status: ok; package process remained present after 30 seconds. This is process-liveness only, not visual/OCR or touch verification.
- Emulator harness emitted ADB connection retries and malformed overlay-enable shell warnings; the job nevertheless completed successfully. No shader-link failure is visible in the captured log excerpt, but screenshot pixels were not independently inspected in this run.

APK artifact:
- GitHub artifact: https://github.com/ninjun42215-gif/KindleWake/actions/runs/47471428167/artifacts/15912490008
- Artifact ID: 15912490008; size 65,297,787 bytes.
- GitHub artifact ZIP digest: `sha256:664327c2c308fc2c18ac90211f5127e3872404caf1dcbe4c1d8589e12d88f81a`.
- Artifact metadata binds it to branch `fix/campaign-save-finite-number-validation-2026-12-05` and exact head `1a218933fc7e57691b97a341f4d5d318c16b43bc`.
- APK inner-file SHA-256 was not independently computed; do not describe this as an independently verified APK binary hash or production artifact.

## Interior content follow-up — PR #201
PR: https://github.com/ninjun42215-gif/KindleWake/pull/201
Exact head: `42b15ecabb9c87586796243d809221016fdf1334`
Base: `art/vessmoor-tarnholt-keep-interiors` (stacked on PR #199).

- YAML Lint #47490057367 — success.
- Regional Interior Content Validation #47490057369 — in progress at last poll; its connectivity/content validation step was still running.
- Parent PR #199's earlier validation run #47283051187 was cancelled; it is not a pass. PR #201 has its own fresh validation run.
- PR #201 modifies only the `redwater_storehouse` rows in `locations.json`, adds the map to the authored-interior regression targets and extends workflow branch triggers. Parent dependency #199 must be reviewed/integrated before #201.
- Screenshots, room walkthroughs and physical Android touch/frame-pacing review remain outstanding.

## Governance and release qualification
- Repository metadata confirms default branch `main`, public repository, and integration permissions available to this connection. Branch-protection status was not freshly queried in this run; previous QA evidence reported protection disabled, so owner confirmation remains required.
- No physical handset was tested.
- No production APK/release was approved.
- Do not infer visual success from process-liveness or a successful APK build.
- Continue investigating the legacy GLES3/SwiftShader black-screen reports using actual captured screenshots and logcat on representative graphics paths.
