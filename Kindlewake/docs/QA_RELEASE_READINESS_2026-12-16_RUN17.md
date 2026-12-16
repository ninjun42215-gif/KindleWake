# QA & Android Release Readiness — Run 17

Date: 2026-12-16

## Executive status

- Main remains at `13f66ec19476c9af5ed2b5c81af95e4d8a026876` (latest commit returned: 2026-11-19).
- Android production release remains **HOLD**.
- Dungeon visual PR #209 still has no successful full-suite result on its current head.
- QA PR #212 now has its own exact-head Godot 4.2.2 validation workflow. The first run is in progress; no pass is claimed.
- QA handoff PR #208 has a clean 7-commit comparison to main (7 ahead, 0 behind) and is currently reported mergeable, but remains draft.

## Repository and PR inspection

Repository: https://github.com/ninjun42215-gif/KindleWake

Latest main commit search returned:
- `13f66ec19476c9af5ed2b5c81af95e4d8a026876` — Document local architecture tile atlas production pass, 2026-11-19.
- No newer main commit was returned.

Relevant open PRs:
- #169 — regional settlement architecture; base/head dependency for #209.
- #209 — dungeon floor identity; current head `55fd338c2ad35fd7172cebd766370206b68ae1dd`, base `38f7ebeef8561563ce3348a479e4e0edfaa16a8f`; draft, mergeable at inspection.
- #212 — two architecture regression assertion corrections; latest head after this run's workflow addition: `64e0d6117c43fcb8152c9cd755aae634ffa0a898`, base `38f7ebeef8561563ce3348a479e4e0edfaa16a8f`; draft.
- #211 — open Android GLES3 startup issue.
- #208 — QA handoff; head before this report `5c4fb1aa53ae7a1b3270f82cfce087a814214a35`, base main; 7 ahead / 0 behind; mergeable at inspection.

Branch search returned mainline, QA and art branch families. The QA and art searches were paged to completion; the initial mainline search returned a continuation cursor and was not exhaustively paged. No claim of a complete all-branch inventory is made.

## Dungeon/architecture regression findings

PR #209 current head: `55fd338c2ad35fd7172cebd766370206b68ae1dd`.

Exact-head Godot run #49482817577:
https://github.com/ninjun42215-gif/KindleWake/actions/runs/49482817577

Job #152330682466:
- Godot 4.2.2 version check: passed.
- Clean editor import/global-class registration: passed.
- Strict project regression suite: failed.
- Final output: `Checks: 1038   Failures: 2`.

Both failures are the inherited architecture source-string assertions:
- clay/slate roof variant expression;
- town facade variant expression.

The dungeon palette-specific assertions passed in that run, but the complete suite is not green. The failures were traced to tests expecting the former coordinate-only `h` expression after the renderer moved to settlement-seeded `architecture_h`.

### Focused QA workflow added to PR #212

PR #212 previously had YAML lint only; it did not have an exact-head Godot run. This run added:

`.github/workflows/regional-architecture-godot-validation.yml`

The workflow:
- runs on pushes to the QA branch and relevant PR path changes;
- uses Godot CI 4.2.2;
- pins checkout to immutable commit `11bd71901bbe5b1630ceea73d27597364c9af683`;
- performs clean editor import/class registration;
- runs the full `tests/run_tests.gd` suite;
- uses `contents: read`, bounded timeouts and non-cancelling concurrency.

Workflow file commit:
`64e0d6117c43fcb8152c9cd755aae634ffa0a898`

Exact-head GitHub Actions:
- Regional Architecture Godot Validation #49778263840 — in progress at final poll.
- Workflow YAML Lint #49778263894 — in progress at final poll.

No Godot or YAML pass is claimed for this new head until those runs complete. The workflow change is confined to PR #212; no main or visual branch was modified.

## Android release blocker

Issue #211 remains open:
https://github.com/ninjun42215-gif/KindleWake/issues/211

The previously inspected Android log contains:
- Godot 4.2.2 / OpenGL ES 3.0 / GL Compatibility on Google SwiftShader;
- `GL_MAX_FRAGMENT_UNIFORM_VECTORS (261)` shader-link failure;
- GodotActivity destruction and process exit;
- a black emulator screenshot.

The most recent inspected Android run on the QA handoff head was #49518666614:
https://github.com/ninjun42215-gif/KindleWake/actions/runs/49518666614

Exact source SHA: `5c4fb1aa53ae7a1b3270f82cfce087a814214a35`.

Its steps show:
- project import, scene smoke, strict tests and APK export: passed;
- APK upload: passed;
- emulator installation/launch/process verification step: failed.

Artifacts from that exact run:
- APK archive #16867009532, 65,297,737 bytes, SHA-256 `d57019ce8cddb67fd503070b2162e18df8ef038fa7e5f53cdf6d6cdaa052d4af`.
- Diagnostic logs #16867917535, 92,725 bytes, SHA-256 `8afef1e3300b259b8877358a9dae9dd6ade213b88b23a0cc64fe36ccf03851fe`.

These are diagnostic artifacts only, not approved release binaries. No physical handset test has been performed.

### New source-audit clarification added to Issue #211

The current main `Kindlewake/project.godot` selects GL Compatibility for desktop and mobile, but contains no explicit `[shader_globals]` section or global shader buffer-size override.

The source audit found no checked-in custom shader sources (`.gdshader`, `.gdshaderinc`, `.shader`, `.glsl`, `.spv`) or material resources (`.tres`, `.res`) on main, and no `RenderingServer.global_shader_parameter*` registrations/setters.

This means the GLES3 link failure is real evidence, but is not yet attributable to a checked-in custom shader or explicit global-shader registration. The next investigation should examine Godot 4.2.2's generated CanvasItem/CanvasRenderer shader specialization, imported/runtime-generated resources and the exact startup scene/material state. The global-shader-buffer warning and fragment-uniform limit are distinct constraints; lowering the former without evidence is not a safe fix.

This clarification was posted to Issue #211 as comment #7767874001. No renderer setting or gameplay code was changed.

## Mainline workflow evidence

For main SHA `13f66ec19476c9af5ed2b5c81af95e4d8a026876`, the returned push-run inventory includes:
- Project Health Audit #44446304110 — success.
- Synchronize Project Version #44446304299 — success.
- Manual Source Handoff Snapshot #44446304164 — success.
- Build Android APK #44446304169 — failure at Android emulator process-liveness.
- Workflow YAML Lint #49266956816 — success.

The mainline Android run is historical relative to this report and does not constitute a new build for today's source. Its process-liveness failure remains a release gate.

## Security and provenance

- Project remains offline-first; no QA change adds permissions, networking, or runtime dependencies.
- New workflow grants only `contents: read`.
- Checkout action is pinned to an immutable commit in the newly added workflow.
- No secrets were accessed or exposed.
- No external assets were added.
- No save, story, map geometry, encounter or gameplay data was changed.

Repository branch protection settings were not independently verified in this run.

## Actions and remaining risks

1. Wait for #49778263840 and #49778263894; inspect full job logs.
2. If the corrected architecture tests pass, rerun PR #209 against the corrected parent dependency. Do not merge/retarget stacked branches as standalone changes.
3. Keep Issue #211 release-blocking; identify the generated shader variant and scene/material state before changing rendering settings.
4. Fix the emulator overlay shell invocation separately from the app-side renderer investigation.
5. Rebuild APK from the exact corrected source SHA, retain process-liveness and screenshot checks, and verify artifact provenance.
6. Complete editor visual review at landscape, portrait and compact-phone sizes, then physical Android touch, pause/resume, save/load and frame-pacing tests.

## Safety record

No merge, force-push, branch deletion, repository-setting change, release publication or secret access occurred. Main was not modified. No physical-device verification is claimed. No production-signed APK is approved.
