# KindleWake — Next AI Start Here

**Canonical repository:** https://github.com/ninjun42215-gif/KindleWake  
**Project directory:** `Kindlewake/`  
**Live main SHA inspected:** `13f66ec19476c9af5ed2b5c81af95e4d8a026876` (19 November 2026)  
**Engine:** Godot 4.2.2 · GL Compatibility · Android  
**Game / Android version:** `0.12.0 / 1200` · **Save schema:** `4` · **Level cap:** `250`  
**Checkpoint refreshed:** 24 December 2026

## Live audit refresh — 24 December 2026

- The live default branch is still `main` at `13f66ec19476c9af5ed2b5c81af95e4d8a026876`. The latest main commit is dated 19 November 2026; repository metadata records the latest push to any branch on 23 December 2026. Do not confuse feature-branch activity with a mainline update.
- The repository currently has **75 open pull requests** and **218 branch refs** across three branch-listing pages. Many PRs are stacked or archival; inspect exact base/head SHAs and dependencies rather than treating the total as merge-ready work.
- Equipment follow-up [PR #215](https://github.com/ninjun42215-gif/KindleWake/pull/215) is open/draft at `f7a8bf474e8c44120b76ff5d9e3fc87fbdddb9f9`, based on the exact head of parent [PR #174](https://github.com/ninjun42215-gif/KindleWake/pull/174) (`4c4400d8565e02d9c6cad23e580c85b7c4c1c263`). PR #174 remains open/draft and targets main. Keep this dependency order; do not retarget or merge the child directly to main.
- Exact-head checks on #215 currently show **two successful Workflow YAML Lint runs only** (22 December 2026). The commit status is pending with no status contexts; no Godot gameplay suite, Android APK, scene-smoke or physical-device result exists for this exact head. Do not describe equipment normalization as runtime-validated.
- The latest main-SHA workflow records found are Safe Auto Merge skips and Workflow YAML Lint successes through 17 December 2026. No current-main Android build result was found in the retrieved run list. Re-run/locate the full required exact-SHA gates before treating main as freshly build-verified.
- The feature branch source inspection confirms the shared enhancement resolver is used for armor and bonus statistics, with the resolved integer used for weapon power; malformed enhancement values are normalized in character construction and restoration. Runtime correctness remains unproven until Godot 4.2.2 import and strict tests run on the exact head.
- Physical Android QA remains a separate release gate. Preserve the established offline-only design, GL Compatibility renderer, version `0.12.0 / 1200`, save schema `4` and level cap `250`; no save migration or production release was performed in this audit.

> This is a repository-state handoff, not a claim that the current main build is Android release-certified. Always recheck exact-head GitHub Actions before relying on a build result.

## Product and compatibility contract

- Offline-first mature fantasy tactical JRPG. Do not add accounts, backend services, multiplayer or Android INTERNET permission.
- Preserve the established story, quests, characters, seven-continent atlas, combat, class progression, equipment, runes, traits, companions, faction/realm systems and Chronicle/family progression.
- The atlas is not seven completed playable continents. The current playable regional scope must be checked against authored maps and tests; do not describe all seven continents as fully playable.
- Keep save schema 4 compatible. Never change schema, remove fields, reset player data or alter campaign semantics without an explicit backward-compatible migration and legacy-save regression coverage.
- Preserve Android/mobile constraints and the existing GL Compatibility renderer unless a measured, reproducible issue justifies a focused change.

## Live repository findings — 17 December 2026

### Main source and renderer

- Main remains `13f66ec19476c9af5ed2b5c81af95e4d8a026876`; its commit message is “Document local architecture tile atlas production pass”.
- `Kindlewake/project.godot` selects `gl_compatibility` for desktop and mobile.
- A complete recursive main-tree inventory returned 398 entries. No checked-in `.gdshader`, `.gdshaderinc`, `.shader`, `.glsl`, `.spv`, `.tres` or `.res` files were found, and no explicit global shader registrations were found in the searched source.
- Android issue [#211](https://github.com/ninjun42215-gif/KindleWake/issues/211) records a GLES3/SwiftShader fragment-uniform link failure and GodotActivity teardown in prior emulator diagnostics. The source inventory means the precise failing shader variant is still unidentified; investigate engine-generated CanvasItem/CanvasRenderer variants, imported/runtime resources and the actual title scene. Do not blindly lower global shader limits, remove visual effects or claim the source cause is known.
- Recommended diagnosis: reproduce the same export on a minimal blank Control/CanvasItem scene and on the title screen, capture complete shader compiler/linker output and logcat, then bisect scene/resource additions. Preserve GL Compatibility and mature visual effects until a minimal, evidence-backed correction is available.

### Regional interior and visual validation

- [PR #207](https://github.com/ninjun42215-gif/KindleWake/pull/207) records successful exact-head push and PR watchdog runs on `43344e50ccaef3bc9e914f934d0098b2f5e87c93`: [push run #48961815247](https://github.com/ninjun42215-gif/KindleWake/actions/runs/48961815247) and [PR run #48961818796](https://github.com/ninjun42215-gif/KindleWake/actions/runs/48961818796). The push output records 100 regional-interior checks and zero failures. This is headless catalogue/content validation, not visual or device QA.
- [PR #169](https://github.com/ninjun42215-gif/KindleWake/pull/169) is the regional settlement architecture parent; [PR #209](https://github.com/ninjun42215-gif/KindleWake/pull/209) is a stacked dungeon floor-identity child. Respect the dependency: review/integrate the parent before its child. PR #209's documented exact-head suite found two source-string assertion failures caused by seeded `architecture_h` variants; [PR #212](https://github.com/ninjun42215-gif/KindleWake/pull/212) updates those QA assertions on the parent architecture branch. A fresh exact-head Godot run is required; do not claim the visual chain is validated from YAML lint alone.
- Interior/headless checks do not establish visual room quality, mobile layout, map walkthroughs or GPU performance.

### Android release gate

- APK export or installation is not proof of successful gameplay. Historical emulator evidence includes a successful export/install followed by GodotActivity teardown and process-liveness failure; another API 35 Google APIs/OCR run recorded a readable title/menu on its own exact head. These are different source/workflow snapshots and must not be conflated.
- Physical Android QA remains outstanding in the handoff evidence reviewed here. Test title → creator → new game, Chapter 1 courtyard interaction, map travel/wrap, battle controls, pause/resume, safe areas/orientation, long sessions, low-memory behavior and save → force-stop → relaunch → Continue on real devices.
- Do not publish a production release or label an APK verified without exact-source provenance, successful runtime checks and device qualification.

## Open work to inspect before touching code

These are live PR candidates found during the 17 December inventory; re-fetch their current state, head/base SHAs, changed files, dependency and exact-head checks before acting.

- [#208 — QA/release-readiness handoff](https://github.com/ninjun42215-gif/KindleWake/pull/208), documentation-only.
- [#212 — architecture variant test expectations](https://github.com/ninjun42215-gif/KindleWake/pull/212), QA-only and stacked on the regional architecture parent.
- [#209 — dungeon material identity](https://github.com/ninjun42215-gif/KindleWake/pull/209), stacked on #169.
- [#210 — README checkpoint correction](https://github.com/ninjun42215-gif/KindleWake/pull/210), documentation-only.
- [#207 — regional watchdog trigger coverage](https://github.com/ninjun42215-gif/KindleWake/pull/207), successful 100-check headless validation documented above.
- [#170 — lethal status battle-turn recovery](https://github.com/ninjun42215-gif/KindleWake/pull/170), review for combat soft-lock recovery.
- [#174 — equipment enhancement stat scaling](https://github.com/ninjun42215-gif/KindleWake/pull/174), review for enhanced equipment bonus correctness and legacy records.
- [#182 — governor stat bonuses](https://github.com/ninjun42215-gif/KindleWake/pull/182), review realm income/stability effects and caps.
- [#193](https://github.com/ninjun42215-gif/KindleWake/pull/193), [#196](https://github.com/ninjun42215-gif/KindleWake/pull/196) and [#200](https://github.com/ninjun42215-gif/KindleWake/pull/200) cover personality, rune AP and campaign numeric/save integrity. Check dependencies and exact heads; do not duplicate them.

The repository has 215 branch refs across the three branch-search pages. Many are historical, stacked or divergent. Branch existence is not evidence of a merge-ready feature. In particular, inspect parent/base relationships before using any `art/*`, `qa/*`, `feature/*` or `fix/*` branch. Never bulk-merge stale branches.

## Engineering workflow

1. Inspect live main SHA, all relevant open PRs, branch/base relationships, recent commits, changed files, workflow runs and handoff notes.
2. Search for an existing implementation before starting a feature. Do not collide with QA or visual branches.
3. Create a dedicated branch from the verified current main (or the explicitly required parent for a stacked PR). Never write directly to main.
4. Keep each change narrow. Preserve story, authored content, JSON contracts, save schema and player data. Add regression tests for behavior and legacy saves.
5. Run the Godot 4.2.2 clean import before script-based tests so global `class_name` registration exists; then run the relevant focused test and the full strict suite.
6. Require Build Android APK, Project Health Audit, Workflow YAML Lint and Version Sync on the exact PR head when those workflows apply. Recheck after every documentation commit because it changes the head SHA.
7. Inspect Android logs/screenshots and distinguish import, headless tests, APK export, emulator rendering, process survival and physical-device gameplay. Never infer one from another.
8. Open/update a reviewable PR with exact commits, changed files, rationale, tests, risks and parent dependencies. Keep it draft until evidence and human review justify readiness.
9. Never merge, force-push, delete branches, change repository settings, expose secrets or perform destructive migrations.
10. After meaningful work, update the continuation handoff with exact source SHA and verified evidence.

## Recommended next sequence

1. Continue issue #211 with a minimal-scene versus title-scene GLES3 reproduction and capture the exact failing generated shader/uniform declaration.
2. Re-run the regional architecture/dungeon chain after the #212 assertion adjustment; confirm the actual Godot suite, then perform editor screenshots and mobile-size walkthroughs.
3. Review existing combat #170, equipment #174, governor #182 and save/rune/personality PRs for dependency-safe integration rather than creating duplicate systems.
4. Complete physical Android campaign QA, including save/Continue after force-stop.
5. Reconcile `docs/SESSION_HANDOFF.md`, the README and design/production notes against the live main SHA when their owners' current PRs are understood.

## Source of truth

- Repository: https://github.com/ninjun42215-gif/KindleWake
- Main commit inspected: https://github.com/ninjun42215-gif/KindleWake/commit/13f66ec19476c9af5ed2b5c81af95e4d8a026876
- Android renderer issue: https://github.com/ninjun42215-gif/KindleWake/issues/211
- Actions: https://github.com/ninjun42215-gif/KindleWake/actions

This document supersedes its stale November 16 checkpoint. Historical notes elsewhere in the repository remain historical unless independently revalidated against the current exact commit.
