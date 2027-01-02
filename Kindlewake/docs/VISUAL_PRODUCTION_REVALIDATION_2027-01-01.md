# Visual Production Revalidation — 1 January 2027

## Live repository state

Inspected the live repository through the GitHub connector on 1 January 2027:

- Default branch `main` remains at `13f66ec19476c9af5ed2b5c81af95e4d8a026876`.
- [PR #217](https://github.com/ninjun42215-gif/KindleWake/pull/217) is open, draft, and mergeable. Its current head at inspection was `2e9771880e1662a9a2e6ae92613a25f2927d19b4`; it remains documentation-only.
- Visual architecture remains deliberately stacked: [#167](https://github.com/ninjun42215-gif/KindleWake/pull/167) → [#169](https://github.com/ninjun42215-gif/KindleWake/pull/169) → [#209](https://github.com/ninjun42215-gif/KindleWake/pull/209).
- Equipment regression PR [#216](https://github.com/ninjun42215-gif/KindleWake/pull/216) remains stacked on #215 and #174; its test-file overlap must be preserved during integration.
- Portrait/identity work #157 and companion work #161/#162 remain relevant to central asset-ledger reconciliation.

The branch search returned 200+ branches across two pages. The art branches for title screen, heraldry, enemy roster, interiors, rune VFX, trade-goods icons, launcher icon, portraits, and mobile controls remain present. Branch presence is not proof of merge or runtime acceptance.

## Current Android evidence

The latest recorded Android run on the art audit PR is [#52693744361](https://github.com/ninjun42215-gif/KindleWake/actions/runs/52693744361). Its job record confirms:

- Godot import, headless scene smoke, strict tests, APK export and APK upload completed successfully.
- The emulator install/launch step failed.
- The release-attachment job was skipped.

The associated [Issue #211](https://github.com/ninjun42215-gif/KindleWake/issues/211) remains open. The current issue evidence records a black emulator frame and a GLES3 fragment shader link failure reporting 261 active uniform vectors. No exact offending shader/material specialization has been isolated, and no renderer fix is claimed.

### Important diagnostic distinction

Godot's stable shader documentation describes a typical mobile total uniform storage limit of 16,384 bytes (1,024 vec4 equivalents), while the Android diagnostic reports a fragment-stage `GL_MAX_FRAGMENT_UNIFORM_VECTORS` limit of 261. These are distinct limits and must not be treated as the same measurement. A project/global shader-variable buffer warning does not by itself identify the shader variant that exceeded the fragment-stage active-uniform limit.

References:
- Godot stable shading language and uniform limits: https://docs.godotengine.org/en/stable/tutorials/shaders/shader_reference/shading_language.html
- Godot 4.2 ProjectSettings renderer settings: https://docs.godotengine.org/en/4.2/classes/class_projectsettings.html
- Godot renderer architecture: https://docs.godotengine.org/en/stable/tutorials/rendering/renderers.html

Recommended investigation remains to capture the generated shader source/variant and identify the active uniforms at link time. Do not lower global uniform buffer size, change renderer, remove effects, or weaken process-liveness checks without a reproduced causal test. Keep the malformed emulator overlay command separate from app-side shader diagnostics.

## Art and provenance findings

- Main's `project.godot` selects Godot 4.2 / GL Compatibility and uses a 1280×720 canvas-items viewport with expand stretch. It does not show an explicit global shader buffer override.
- Main's `data/asset_provenance.json` records the legacy voxel building packs as unused and non-blocking, and records original KindleWake SVG settlement art and the local architecture atlas as used project-authored content.
- The main `PROJECT_HEALTH_AUDIT.md` wording was corrected in PR #217 to agree with the current provenance record. The ledger's updated date remains 2026-11-19, so future central-ledger reconciliation is still warranted.
- The 26 optional sprite archives remain unverified and unused. No archive was extracted, imported, or newly licensed.
- PR #167's original 48px architecture atlas has a dedicated provenance sidecar; central ledger/credits reconciliation should be coordinated with portrait PR #157, not performed in parallel against shared files.

## Verification and scope

No new runtime assets, scripts, scenes, project settings, save data, gameplay rules, Android permissions, or import settings were changed in this revalidation. No editor screenshots, ten-dungeon visual walkthrough, physical Android test, GPU/frame-time measurement, or renderer fix is claimed.

Next acceptance steps:
1. Isolate the GLES3 fragment shader variant and prove a minimal fix on the API 35 SwiftShader emulator.
2. Preserve the existing strict suite and process-liveness checks; require visible title/menu pixels in the capture.
3. Reconcile central asset ledger/credits for original architecture and runtime portrait assets with PR #157/#161/#162.
4. Integrate architecture in #167 → #169 → #209 order and capture actual scene screenshots.
5. Measure Android texture residency/frame pacing after runtime art integration.
