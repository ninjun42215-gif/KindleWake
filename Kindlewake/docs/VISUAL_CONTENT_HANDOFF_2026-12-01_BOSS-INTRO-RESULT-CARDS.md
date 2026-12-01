# Visual-content handoff — boss identity in battle briefing and result

**Date:** 1 December 2026  
**Repository:** https://github.com/ninjun42215-gif/KindleWake  
**Project:** Kindlewake/ · Godot 4.2.2 · GL Compatibility · Android · offline-first  
**Branch:** art/boss-intro-result-portrait-cards-2026-12-01  
**Parent PR:** [#194 — distinct portrait identities for named boss commanders](https://github.com/ninjun42215-gif/KindleWake/pull/194)  
**Parent branch:** art/boss-portrait-timeline-identity-2026-12-01  
**Parent base SHA:** 4c374c3a90cb93098b6427d932c82496a218b321

## Repository inspection and coordination

- Inspected the current open PR set, art branches, the portrait asset pipeline, character-art standards, project asset manifest, named boss resolver, battle scene, boss character data and strict regression suite.
- The new branch starts from the exact latest handoff head of PR #194. The dependency chain remains #194 → #183 → #171; do not retarget this child directly to main.
- PR #194 already introduced the eight original named boss portraits and a strict allowlisted resolver, and uses those portraits in the battle turn-order strip.
- This follow-up reuses that exact resolver and portrait files. It does not edit the shared portrait manifest, central credits, companion portraits, enemy roster atlas, battle VFX assets or battlefield surface atlas.

## Delivered

Named boss identity cards now appear in two additional battle contexts:

1. **Pre-battle briefing:** the recognized opposing commander is shown beside the encounter briefing before the player begins the battle.
2. **Battle result:** the same commander portrait and name remain visible on victory, defeat or game-over results.

The same allowlisted BossPortraitResolverScript.load_commander_portrait() call is used by the briefing and result card. A missing, generic or mismatched portrait leaves the card hidden; ordinary enemies never borrow a hero or unrelated boss face.

### Presentation details

- 72×72 logical-pixel portrait display, aspect-preserving.
- Compact dark ink panel with a restrained brass border and warm text hierarchy.
- Decorative controls use MOUSE_FILTER_IGNORE; the cards do not intercept map or menu input.
- The cards are hidden by default and only become visible after a recognized commander portrait resolves.
- Existing briefing text, scroll container, buttons, result/reward text, turn timeline and encounter flow remain in place.

## Changed files

- Kindlewake/scripts/ui/battle_scene.gd — reusable card builder, allowlisted identity refresh and integration into pre-battle/result overlays.
- Kindlewake/tests/run_tests.gd — five focused source-contract assertions for card construction, briefing/result integration, size and resolver use.
- Kindlewake/docs/VISUAL_CONTENT_HANDOFF_2026-12-01_BOSS-INTRO-RESULT-CARDS.md — this handoff.

## Preservation and performance

- No new portrait artwork, fonts, textures, shaders, plugins, audio, autoloads or external dependencies.
- No new gameplay data, character IDs, battle rules, combat calculations, boss phases, quest flags, story/dialogue, save schema, save files, project version or Android permissions.
- The existing SVG portrait resources are reused; no second copy or duplicate asset is created.
- UI controls are created once with the battle HUD. No per-frame allocations, timers, animation loops or continuous redraw work are introduced.
- Texture residency, SVG import cost and Android frame pacing remain unmeasured; the existing portrait-set estimate is not a device measurement.

## Commits

- Battle briefing/result integration: 88eb3da683b4cd47a5afddf7a434d61d4290e254
- Focused regression assertions: 8b310c72d466d2e4a597265976690bbb9594ce2f

## Verification status

The parent PR #194 recorded Godot 4.2.2 import, 20/20 scene smoke and 1,101 strict checks passing on its own exact head. Those results do not validate this child branch.

This child adds five assertions; the expected strict-suite count is therefore 1,106 if no other tests change.

- [Workflow YAML Lint #3513](https://github.com/ninjun42215-gif/KindleWake/actions/runs/46598468309) passed on initial handoff/code head cfe2b5b3c19f23b2bd44b79218ce1f3f44839a43; all reported lint and repository-safety steps completed successfully.
- The available workflow-run lookup does not expose the push-triggered Visual Content Validation result. Exact-head Godot import, scene smoke and strict-suite execution therefore remain unverified; no result is claimed.
- The project defines Visual Content Validation for pushes to art/** branches. Its exact run still needs to be inspected before this child can be considered engine-verified.

## Human QA still required

- Inspect the pre-battle card and result card in the Godot editor at 16:9 and compact landscape phone sizes.
- Confirm long commander names wrap without pushing briefing text or action buttons off-screen.
- Review all eight new boss portraits plus Hask at 72×72 and compare them with the 58×58 timeline crop.
- Verify portrait rendering, texture residency, touch behavior and frame pacing on a physical Android device.
- No emulator screenshot, APK build or physical-device verification is claimed by this handoff.

## Disposition

Keep this PR draft and merge only after parent #194 and its dependencies #183/#171 are reviewed and integrated. Main is not targeted or modified. No merge, force-push, branch deletion, user-work overwrite, release publication or third-party asset import occurred.
