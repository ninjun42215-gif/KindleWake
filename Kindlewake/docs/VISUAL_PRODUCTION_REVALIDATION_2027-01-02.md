# Visual Production Revalidation — 2 January 2027

## Live repository state

Rechecked the live repository, PRs, visual branch, asset records, renderer source and handoff notes on 2 January 2027.

- Main remains at `13f66ec19476c9af5ed2b5c81af95e4d8a026876`.
- [PR #217](https://github.com/ninjun42215-gif/KindleWake/pull/217) remains open and draft on `art/optional-asset-provenance-audit-2026-12-28`.
- The branch compares as 7 commits ahead / 0 behind main. Its three-file diff remains documentation-only: the optional sprite-pack intake audit, project-health audit wording, and the 1 January visual revalidation.
- The current recorded visual audit commit is `ae15bad8b6ddd86755dd1275058d9f21ea6ac61e`. No runtime or asset change is included in this update.

## Critical correction: green Android workflow is not visual acceptance

Fresh exact-commit workflow lookup for `ae15bad8b6ddd86755dd1275058d9f21ea6ac61e` returned four completed runs:

- [Build Android APK #53098519927](https://github.com/ninjun42215-gif/KindleWake/actions/runs/53098519927): workflow conclusion **success**.
- [Project Health Audit #53098519940](https://github.com/ninjun42215-gif/KindleWake/actions/runs/53098519940): **success**.
- [Workflow YAML Lint #53098519964](https://github.com/ninjun42215-gif/KindleWake/actions/runs/53098519964): **success**.
- [Synchronize Project Version #53098519923](https://github.com/ninjun42215-gif/KindleWake/actions/runs/53098519923): **success**.

Do not describe the Android run as a clean renderer pass. The latest [Issue #211 evidence/comment](https://github.com/ninjun42215-gif/KindleWake/issues/211#issuecomment-8278650727) inspected the exact-run diagnostic artifact and found:

- `SceneShaderGLES3: Program linking failed`.
- `Fragment shader active uniforms exceed GL_MAX_FRAGMENT_UNIFORM_VECTORS (261)`.
- Repeated shader compile/bind errors and a global shader-variable buffer warning.
- The 1368×632 emulator capture shows a dark title/menu panel and button rectangles, but the title and button labels are not visible/readable.
- The current workflow's logcat assertion ends in `|| true`, suppressing the failure signal. Process-liveness alone does not establish successful rendering.

Therefore the Android workflow's green conclusion is a false-positive for visual/runtime acceptance. The issue remains release-blocking. Keep the renderer fix and CI assertion repair with core engineering; do not edit their workflow or renderer files from this art branch. Do not change renderer settings, remove effects or lower uniform limits without isolating the generated shader variant and reproducing the cause.

## Runtime art and scene inspection

Inspected the main-branch `scripts/ui/location_scene.gd` and `scripts/ui/art.gd` sources.

- The local-map renderer preloads the original 11-cell, 48px local architecture atlas and uses the existing map/door/NPC/quest flow. The source retains the existing 48px orthogonal grid and map data.
- The art renderer contains project-authored character-atlas and environmental-prop drawing paths alongside existing protagonist/companion sprite rendering.
- [PR #209](https://github.com/ninjun42215-gif/KindleWake/pull/209) describes ten deterministic dungeon material identities, implemented in the existing LocalMap renderer without a new shader or persistent texture allocation.
- Existing visual dependency order remains [#167](https://github.com/ninjun42215-gif/KindleWake/pull/167) → [#169](https://github.com/ninjun42215-gif/KindleWake/pull/169) → [#209](https://github.com/ninjun42215-gif/KindleWake/pull/209). Preserve this order; do not cherry-pick the child directly onto main.

Headless checks are not a substitute for the ten-map editor/runtime screenshot walkthrough, interaction checks, mobile viewport review or physical-device performance measurements. None of those visual/device acceptance items was completed in this revalidation.

## Asset provenance

- Main's `data/asset_provenance.json` records the legacy voxel-building pack as unused and non-blocking; `assets/art/CREDITS.md` records the original project SVG settlement replacements.
- The 26 optional sprite archives remain unverified and unused. No archive was opened, extracted, imported or redistributed.
- PR #167's original local architecture detail atlas has a dedicated provenance sidecar. Central provenance/credits reconciliation must remain coordinated with portrait PR #157, which modifies the same shared ledger files.
- Do not treat compressed ZIP size as texture memory or infer licensing from archive names.

## Scope and next acceptance steps

This update is documentation-only. No runtime scripts, scenes, assets, import settings, project settings, save data, gameplay, Android workflow, permissions or main-branch files were changed.

1. Core engineering: fix the swallowed logcat assertion and isolate the generated GLES3 shader variant; retain visible-title OCR/pixel validation and process-liveness checks.
2. Visual integration: review #167, then #169, then #209 in dependency order and capture actual in-editor/runtime screenshots of all ten dungeons and representative settlements.
3. Portrait integration: coordinate central ledger/credits with #157/#161/#162; verify selected portrait identity across creator, overworld, town and battle.
4. Asset acceptance: retain the 26 optional archives as blocked until authoritative commercial-use, modification and compiled-game redistribution rights are recorded.
5. Device acceptance: measure Android memory, frame pacing and rendering on a supported physical device after the visual branches are integrated.

No merge, force-push, main write, unverified asset import, renderer fix, editor screenshot or physical-device test is claimed.
