# Visual and UX handoff — virtual-stick lifecycle recovery

**Date:** 2 December 2026  
**Repository:** `ninjun42215-gif/KindleWake`  
**Project root:** `Kindlewake/`  
**Branch:** `ux/virtual-stick-lifecycle-reset-2026-12-02`  
**Base:** `art/precision-mobile-virtual-stick-2026-11-30` at `8395a04821e45c7ebf27934ddc1d2420f459e074`  
**Runtime target:** Godot 4.2.2, GL Compatibility, Android, offline-first

## Repository and dependency inspection

- Confirmed the repository default branch is `main`; main's current head at inspection was `13f66ec19476c9af5ed2b5c81af95e4d8a026876`.
- Inspected open visual/content work, including the virtual-stick parent PR #192, named-boss portrait PRs #194/#195, regional atlas PR #190, and active settlement/battlefield/title/portrait/audio work.
- This follow-up is intentionally stacked on PR #192 because its controller implementation is the direct parent of this change. It does not retarget or rewrite that parent.
- Inspected `World.tscn` and `scripts/ui/world_scene.gd`: the world scene instantiates `VirtualStick` and consumes its existing normalized `value`; no scene rewiring is needed.
- Inspected the art credits and asset pipeline. No new third-party asset, optional sprite pack, image, font, sound or shader is introduced. Existing optional ZIP packs remain untouched; only assets with explicit verified provenance are eligible for runtime use.

## Delivered

The existing controller already protects finger ownership and has a 14% deadzone. A remaining mobile lifecycle edge case was identified in the parent PR review: Android may pause/background the app or desktop focus may change before the owning finger/mouse release reaches the control.

The controller now resets input on:
- `NOTIFICATION_APPLICATION_PAUSED` (Android).
- `NOTIFICATION_APPLICATION_RESUMED` (defensive Android recovery if pause delivery was interrupted).
- `NOTIFICATION_APPLICATION_FOCUS_OUT` (desktop).
- `NOTIFICATION_APPLICATION_FOCUS_IN` (defensive desktop recovery if focus-out delivery was interrupted).

The reset clears `pointer_id`, `mouse_active` and the normalized movement vector. It emits the existing `vector_changed(Vector2.ZERO)` and redraws only when input was actually active, so repeated/idle lifecycle notifications do not generate redundant signals.

A late drag event from the interrupted finger cannot reacquire the stick: it no longer owns the pointer ID. A new touch can claim the controller normally after the app resumes.

## Preservation and performance

- No change to the 156×156 logical hit area, 14% deadzone, movement radius, vector signal, terrain modifiers, world movement, keyboard/controller input, collision, encounter rules, saves, story, quests or campaign data.
- No scene, autoload, input-map or project setting changes.
- No additional node, timer, animation, shader, texture, font, plugin or asset dependency.
- Lifecycle handling is a small notification branch and a guarded reset; it runs only on lifecycle notifications, not per frame.
- Existing procedural brass-and-ink drawing remains unchanged.

## Regression coverage

The focused `tests/virtual_stick_test.gd` now exercises:
- Existing touch ownership, secondary-finger isolation, deadzone remapping, clamping and mouse drag.
- Android pause clearing an active finger.
- Late drag rejection after pause.
- Desktop focus-out clearing an active finger.
- Focus-out clearing an interrupted mouse press.
- Android resume and desktop focus-in clearing stale mouse state.
- Repeated lifecycle notifications while idle not emitting duplicate movement resets.

The existing `.github/workflows/virtual-stick-validation.yml` runs Godot 4.2.2 import, all-scene smoke, focused virtual-stick tests and the strict project regression suite. Its push filter now includes this follow-up branch, while the pull-request path filter remains scoped to the controller, its test and the workflow.

## Verification status — exact code/test/workflow head `ab72ca5fa6047c9ec15670838a2aa1645c23ff52`

- [Mobile Exploration Stick Validation #46824132557](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46824132557) — **passed**: Godot 4.2.2 editor import, **20/20 authored scenes**, **24/24 focused virtual-stick checks**, and **1,009/1,009 strict project checks**.
- [Workflow YAML Lint #46824132624](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46824132624) — **passed**.
- The focused test explicitly simulated Android pause/resume and desktop focus-out/focus-in notifications, including delayed drag rejection and idle-notification idempotence.
- The final handoff update is documentation-only; no runtime/test/workflow source changed after the verified code/test/workflow head.

Still required after automated validation:

Still required after automated validation:
1. Godot editor inspection at 1280×720, 720×1280 and 360×640.
2. Physical Android interruption testing: notification shade, app switch, system permission/dialog, lock/unlock, resume, one-finger movement and multi-touch.
3. Confirm the controller remains legible over grass, forest, water and snow and does not cover interaction prompts.
4. Android rendering was not exercised by this child workflow. The mainline legacy AOSP/SwiftShader smoke has a documented black-screen failure; draft QA PR #164 proposes an API 35 Google APIs x86_64 emulator path and reports a successful exact-head emulator smoke on 26 November 2026. PR #164 remains unmerged, so that newer CI path is not yet the mainline baseline. No physical handset test is claimed here.

## Provenance

All changes are original KindleWake GDScript/test/workflow/documentation authored for this repository. No third-party art or code was imported. The controller's existing procedural brass-and-ink appearance is preserved.
