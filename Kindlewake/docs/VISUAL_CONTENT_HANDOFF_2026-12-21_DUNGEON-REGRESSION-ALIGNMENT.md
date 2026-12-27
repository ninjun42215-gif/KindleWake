# Visual & Content QA Handoff — Dungeon/Architecture Regression Alignment

Date: 2026-12-21; verification addendum: 2026-12-23

## Scope

Updated the two regional architecture source assertions in `Kindlewake/tests/run_tests.gd` on the existing dungeon visual branch. The seeded renderer uses `architecture_h`; the older checks still searched for the pre-seeding `h` expression.

## Change

Commit: `83460f014ca25988734bb378544d8ef2795bfc43`

- Roof variant assertion now expects `mini(3, int(architecture_h * 4.0))`.
- Facade variant assertion now expects `mini(7, int(architecture_h * 8.0))`.
- No renderer, palette, map, gameplay, save, story, lore, asset or import files changed.
- The two expected expressions were checked against the existing architecture QA correction in PR #212 before applying the narrow change.

## Exact-head validation — confirmed 2026-12-23

The current PR #209 head is `08053939958b86731cb4b062d4f3844b5b989a5a`. GitHub Actions completed successfully against that exact head:

- [Dungeon Environment Art Validation #50745011571](https://github.com/ninjun42215-gif/KindleWake/actions/runs/50745011571): **success**. Godot 4.2.2 version check, clean editor import/global-class registration and strict project suite all passed.
- The downloaded job log ends with **1,038 checks, 0 failures**.
- [Workflow YAML Lint #50745011573](https://github.com/ninjun42215-gif/KindleWake/actions/runs/50745011573): **success**.

This supersedes the earlier pending/failed validation notes for the dungeon branch. It is headless engine validation only; it is not editor screenshot approval or Android device qualification.

## Remaining visual/device acceptance

- Inspect all ten dungeon maps in the Godot editor/runtime.
- Capture landscape, portrait and compact-phone screenshots.
- Walk entry/exit and interact with doors, mechanisms, treasure and boss triggers.
- Measure Android frame pacing and memory on a supported device.
- Keep the GLES3/SwiftShader startup issue tracked separately in issue #211.

No third-party asset pack was added. Dungeon art remains original procedural Godot drawing. Main was not modified; no merge or force-push was performed.


## Live integration audit — 2026-12-27

Repository state was rechecked against the live GitHub API on 2026-12-27. This addendum records current coordination facts; it does not change runtime code or tests.

### Current refs and CI

- PR #209 remains open/draft on `art/dungeon-floor-identity-2026-12-14`, head `73898f07f0af6b6e9ae36028e68db5220c152a58`, based on PR #169's architecture branch. Exact-head workflows remain green: [Dungeon Environment Art Validation #51265087076](https://github.com/ninjun42215-gif/KindleWake/actions/runs/51265087076) and [Workflow YAML Lint #51265087028](https://github.com/ninjun42215-gif/KindleWake/actions/runs/51265087028).
- The current equipment regression child, PR #216, is open/draft at `d90b12ac15db3d14339c4193fff1e4c97340d218`, stacked on #215 → #174. It modifies `Kindlewake/tests/run_tests.gd` and adds save-roundtrip assertions for composite and legacy enhancement keys plus fractional truncation/clamping. Its exact-head workflow lookup currently returns YAML lint only ([#51892632598](https://github.com/ninjun42215-gif/KindleWake/actions/runs/51892632598)); Godot import and strict-suite validation are still pending. Do not treat the shared test file as reconciled or #216 as runtime-validated.
- The Android workflow-hardening PR #164 remains open/draft at `f6a4fb0b9ce3b653f96d146aef9022bcca558fb2`. Its documented exact-head checks passed on 2026-11-26, including API 35 Google APIs x86_64 emulator title/menu OCR, resumed Godot activity and renderer/logcat guards. This is historical CI evidence, not a fresh 2026-12-27 run, production signing, or physical-device qualification.

### Shared-file integration rule

PRs #209, #212, #215 and #216 all touch `Kindlewake/tests/run_tests.gd`. Preserve all independent assertions when reconciling; do not replace the file from one branch wholesale. Keep the equipment chain ordered #174 → #215 → #216. Keep the visual architecture chain ordered #167 → #169 → #209. Run the combined Godot 4.2.2 import and strict suite after integration.

### Asset and runtime audit notes

- The main-branch asset provenance ledger is `Kindlewake/data/asset_provenance.json`; the human-readable inventory is `Kindlewake/data/asset_manifest.md` and credits are `Kindlewake/assets/art/CREDITS.md`.
- The ledger's recorded update date is 2026-11-19. Reconcile it with later visual work before any new release; in particular, PR #167's original settlement detail atlas uses a dedicated provenance sidecar because PR #157 was editing shared inventory/credits at the time. Do not mark that atlas as centrally reconciled until the ledger and credits are updated on a coordinated branch.
- The asset manifest describes painterly medieval realism translated into readable 2D/isometric presentation and explicitly keeps the seven-continent atlas distinct from seven fully playable continents. Preserve that distinction.
- The main tree contains an optional sprite-pack intake directory. It is not an approved runtime library. Do not import an archive until its exact contents, author, commercial/modification/redistribution rights, dimensions, texture cost and Godot 4.2 import behavior are reviewed.

### Visual acceptance remains open

No new editor screenshots or ten-dungeon interaction walkthrough were available in this audit. No Android frame-time, GPU-memory, thermal or physical-device measurement was performed. The current headless CI pass is not a substitute for these checks. Keep PR #209 draft and stacked until parent architecture dependencies and combined test-file changes are reconciled.

No story, lore, map data, gameplay, save schema, player saves, assets, project version, workflows, permissions or Android signing settings were changed in this addendum. No merge, force-push, branch deletion or main-branch write.
