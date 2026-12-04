# KindleWake QA release-readiness — Run 22 (2026-12-04)

## Repository snapshot

- Repository: https://github.com/ninjun42215-gif/KindleWake
- Main SHA: `13f66ec19476c9af5ed2b5c81af95e4d8a026876` (latest commit search still returns the November 19 commit).
- Open PR search returned 58 entries in the current repository query; notable new work includes #199.
- Branch search returned 100 entries on page 1 and the remaining entries on page 2; the page-2 cursor was exhausted.
- Combined commit status query for main returned no status records. This is not interpreted as a successful CI run.
- No release publication or physical-device result was established in this run.

## New regional interior expansion — PR #199

PR: https://github.com/ninjun42215-gif/KindleWake/pull/199
Branch: `art/vessmoor-tarnholt-keep-interiors-2026-12-04`
Exact branch head: `c2b01a684e3183f1f1d719a52eac19e135334cb2`
Parent PR #186 branch head/base: `23fa13eb6b87905f558b78d18246167eb54f62d2`
Compare against parent: 5 commits ahead / 0 behind.

The change modifies only the `rows` arrays for fourteen existing map IDs in `Kindlewake/data/locations.json`, and adds a focused test, a dedicated workflow and a visual handoff. IDs, dimensions, entry coordinates, doors, NPC/service/story spots and metadata are reported preserved. The new test uses the existing `LocalMap.load_all()` and `LocalMap.validate()` logic across all 58 maps, plus per-room furniture/floor and room-identity assertions.

Exact-head workflow runs:
- [Workflow YAML Lint #47282999941](https://github.com/ninjun42215-gif/KindleWake/actions/runs/47282999941) — success.
- [Regional Interior Content Validation #47282999873](https://github.com/ninjun42215-gif/KindleWake/actions/runs/47282999873) — in progress at inspection. No Godot test pass is claimed.

The workflow uses `actions/checkout@v4` rather than a pinned immutable commit. This is not an observed failure, but it is inconsistent with the pinned-action pattern used in the release-hardening workflow. QA requested pinning to a verified full commit SHA before integration.

Human verification remains required: 14-room screenshots at desktop and compact phone dimensions, actual touch navigation to each interaction point and back to exit, 48px tile-scale readability, and physical Android touch/frame-pacing tests. Keep #199 stacked on #186; do not retarget to main or merge out of order.

## Launcher PNG compatibility — PR #198

PR: https://github.com/ninjun42215-gif/KindleWake/pull/198
Exact head: `bc97afc4c1c79e2b19301c56eae5f8b4141cdd18`
Compare against main: 15 commits ahead / 0 behind.
Parent: PR #189, premium launcher heraldry.

The diff points Android launcher preset entries to generated PNG variants while retaining SVG source art and the project icon reference. The workflow generates PNGs with a pinned Pillow version before validating their signature/dimensions and preset paths.

Exact-head push YAML lint #47050053770 succeeded. No Godot import, Android export, fresh APK, or emulator verification run was returned for this exact head. The validator/workflow code was inspected; it checks PNG signature and IHDR dimensions, then the workflow generates those files with Pillow before validating. This is a useful preflight, not a substitute for Godot export. Keep draft and stacked on #189 until exact-head Android export and a fresh artifact are verified.

## Android and release posture

The previously documented GLES3/SwiftShader uniform-limit failure remains an unresolved release risk; this run did not produce new renderer diagnostics or a fresh APK. PR #164 remains the strongest previously demonstrated API 35 Google APIs/OCR verification path, but it was not rerun in this cycle. No physical Android handset was tested.

Main's latest commit search remains at `13f66ec...`. The combined status endpoint returned an empty status list, so no main CI pass is claimed. The prior Run 21 handoff recorded main branch protection disabled; this run did not re-query the branch-protection endpoint, and no settings were changed.

## QA actions this run

1. Queried open PRs, both pages of branch refs, recent commits and main combined status.
2. Compared #198 against main and #199 against its required parent branch.
3. Retrieved the exact #199 head and inspected its focused GDScript test, dedicated workflow, and visual handoff.
4. Confirmed #199's YAML lint succeeded and its Godot validation was still running at inspection.
5. Inspected #198's validator and workflow; confirmed only YAML lint was returned for the exact head.
6. Added a review comment requesting immutable SHA pinning for #199's checkout action.
7. Updated this QA handoff; no runtime code, saves, workflows, repository settings or main files were changed.

## Release disposition

**NOT APPROVED.** Main remains at `13f66ec19476c9af5ed2b5c81af95e4d8a026876`. No fresh APK was produced or verified in this run. #199's Godot validation was still in progress; #198 lacks Godot export evidence. GLES3 rendering and physical-device QA remain release gates.

No merge, force-push, branch deletion, repository-setting change, secret access or release publication occurred.
