# Visual Content Handoff — Vessmoor, Tarnholt and Keep Interiors

Date: 2026-12-04

## Purpose

Extend the room-dressing pass from PR #186 to the remaining plain Vessmoor and Tarnholt service interiors and two Sallow Keep rooms. The work is intentionally data-only: it uses the existing LocalMap tile vocabulary and renderer, not a new art pack or a parallel scene system.

## Runtime integration

Updated only the rows arrays in Kindlewake/data/locations.json for these 14 map IDs:

- Cindermead: cindermead_inn, cindermead_market, cindermead_recruit
- Redwater: redwater_inn, redwater_market, redwater_recruit
- Milefort: milefort_inn, milefort_market, milefort_recruit
- Tarnholt: tarnholt_inn
- Sallow Keep: sallow_keep_hall, sallow_keep_barracks
- Elderbough: elderbough_watch_hall
- Quillon: quillon_archive

The existing renderer already supports timber floor, carpet, beds, shelves, counters, tables, hearths, barrels, pillars, banners and crates. No renderer changes or new resources are needed.

Room purpose now reads more clearly: inns/guest halls have beds and hearth/table groupings; markets use counters, shelves and storage; muster rooms use banners, pillars and tables; the keep hall uses formal pillars/banner furniture; barracks use beds/crates; the watch hall uses a banner/shelf/desk/pillar grouping; the archive uses shelves, tables, pillars and a banner.

All generic walkable grass cells in the 14 selected interiors were changed to the existing walkable timber-floor glyph. Furniture was placed against room edges rather than across the public aisle. No new doors, service spots, NPCs, dialogue, quest hooks, story records, collision rules or travel links were added.

## Preservation and reachability

- LocalMap allowed/blocked glyph definitions are unchanged.
- Every map ID, width, height, entry coordinate, door dictionary and spot dictionary is retained.
- Furniture placement was accepted only when every authored door remains connected to the entry and every NPC/service/story spot retains a reachable interaction neighbour.
- All 58 authored maps are checked by LocalMap.validate() in the new focused regression.
- No save schema, story, gameplay rule, region catalogue, character data, project setting or version is changed.

## Asset provenance and budget

No new image, texture, font, audio file, plugin, external library or third-party pack is introduced. This pass reuses existing renderer glyphs, so it adds no texture import, texture residency, VRAM or shader cost. There is no external licence dependency.

## Validation

New test: Kindlewake/tests/regional_interior_content_test.gd

Run from the repository root:

    cd Kindlewake
    godot --headless --path . --script res://tests/regional_interior_content_test.gd

The test checks catalogue parsing, all-map LocalMap connectivity, all 14 edited map IDs, furniture/floor coverage and room-specific furniture identities.

Dedicated workflow: .github/workflows/regional-interior-content.yml, using the Godot 4.2.2 CI image and triggering on pushes to this branch and PRs targeting the parent interior-dressing branch.

## Dependency and review order

- Parent: PR #186 — https://github.com/ninjun42215-gif/KindleWake/pull/186
- Parent base/head used: 23fa13eb6b87905f558b78d18246167eb54f62d2
- This branch: art/vessmoor-tarnholt-keep-interiors-2026-12-04

Review and integrate after PR #186. Do not retarget to main or merge out of dependency order.

## Remaining human QA

The data regression does not prove visual composition. Still required:

- Godot editor screenshots of all 14 rooms at 1280×720 and compact phone viewports.
- Walk each interior from entry to every service/NPC/story spot and back through the exit.
- Confirm furniture silhouettes read at the actual 48px tile scale and do not crowd service counters.
- Physical Android touch/scroll and frame-pacing checks.

The previously documented blank AOSP/SwiftShader screenshots are not visual approval. No physical-device or emulator visual verification is claimed by this PR.