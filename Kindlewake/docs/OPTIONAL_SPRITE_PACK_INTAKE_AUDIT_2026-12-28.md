# Optional Art Asset Intake Audit — 28 December 2026

## Purpose

This is a documentation-only intake gate for the optional archives currently stored under `Kindlewake/assets/optional_sprite_packs/`. Their presence in the repository is not approval for runtime use, redistribution, modification, or inclusion in an APK.

**Audit outcome:** 26 archives inventoried; none is approved for extraction or runtime integration by this audit. No archive was opened or imported. The central provenance ledger currently records 11 asset families and does not contain individual records for these optional archives. A filename such as "Free Sample" is not licence evidence.

## Inventory

Sizes are the GitHub-reported compressed archive sizes at the main-branch tree inspection on 28 December 2026. They are not decompressed texture sizes or estimates of runtime memory.

| Archive | Compressed bytes | Intake status |
|---|---:|---|
| Ancient Artifacts.zip | 1,034,714 | Unverified — do not use |
| Ancient Cosmic Portal.zip | 2,710,899 | Unverified — do not use |
| Ancient Crash Site.zip | 2,379,168 | Unverified — do not use |
| Ancient Reliques.zip | 2,580,286 | Unverified — do not use |
| Ancient Rock Statues.zip | 1,956,201 | Unverified — do not use |
| Ancient Temple.zip | 116,364 | Unverified — do not use |
| Ancient Treasure.zip | 1,831,097 | Unverified — do not use |
| Boss Room.zip | 2,208,209 | Unverified — do not use |
| Dragon Room.zip | 2,132,266 | Unverified — do not use |
| Garden.zip | 2,659,321 | Unverified — do not use |
| Isometric Free Sample.zip | 1,023,758 | Unverified — "Free" in filename is not licence proof |
| King Throne.zip | 2,168,133 | Unverified — do not use |
| Princess Chamber.zip | 2,437,445 | Unverified — do not use |
| PyramidShip.zip | 2,035,575 | Unverified — do not use |
| Stairs.zip | 1,151,258 | Unverified — do not use |
| Thirsty Corridor.zip | 115,125 | Unverified — do not use |
| Trapped Room.zip | 2,058,976 | Unverified — do not use |
| Treasure.zip | 2,179,278 | Unverified — do not use |
| VoxelGraveyard_Assets.zip | 1,190,375 | Unverified — do not use |
| auauauaua.zip | 418,005 | Unverified — source not identified |
| susua.zip | 332,977 | Unverified — source not identified |
| uajshs.zip | 818,561 | Unverified — source not identified |
| uqia.zip | 503,503 | Unverified — source not identified |
| usisidiekr.zip | 144,811 | Unverified — source not identified |
| uwuw.zip | 503,503 | Unverified — source not identified |
| zxf.zip | 36,490,865 | Unverified — source not identified |

## Required evidence before any archive can be approved

For each archive, record all of the following in `data/asset_provenance.json` and the human-readable manifest/credits:

1. Exact asset/pack title, author or publisher, and authoritative source URL.
2. The licence text or official licence page captured with a review date.
3. Explicit permission for commercial game use, modification, and redistribution in a compiled game. Record any attribution, share-alike, non-commercial, no-derivatives, or standalone-redistribution conditions.
4. The exact subset extracted and the files actually used; do not mark a whole pack as used if only a permitted subset is integrated.
5. Texture dimensions, formats, colour/alpha characteristics, sprite-sheet frame layout, and total decompressed size.
6. Godot 4.2.2 import compatibility and selected compression/filter/mipmap settings.
7. Runtime references proving the asset is loaded by a scene/script, plus a visual check at native mobile display scale.
8. Estimated and, where available, measured memory/GPU impact on the Android target.

If any of the first three rights checks cannot be established, keep the archive unused and record the blocker. Do not infer rights from a marketplace label, archive filename, or the fact that the ZIP is already in the repository.

## Related active work and coordination

- [PR #167 — Settlement architecture atlas](https://github.com/ninjun42215-gif/KindleWake/pull/167) includes an original project-authored `local_architecture_detail.svg` and a dedicated provenance sidecar. The sidecar states that it is original KindleWake artwork, 384×48 SVG with eight 48×48 cells, and estimates a 72 KiB uncompressed RGBA8 base raster. This audit does not independently measure the Godot import or Android GPU residency.
- The central `data/asset_provenance.json` on main is dated 19 November 2026 and does not yet have a distinct record for that detail atlas. The separate sidecar is useful evidence, but the central machine-readable ledger and credits should be reconciled before the asset is treated as fully catalogued.
- [PR #157 — Protagonist portrait identity](https://github.com/ninjun42215-gif/KindleWake/pull/157) changes the central asset manifest, provenance and credits. Reconcile the atlas record with that work rather than editing the same shared files independently.
- [PR #209 — Dungeon material identities](https://github.com/ninjun42215-gif/KindleWake/pull/209) uses project-authored procedural drawing and introduces no external asset dependency.

## Scope and non-claims

- Documentation only. No archives were downloaded, opened, extracted, modified, or imported.
- No runtime scripts, scenes, gameplay data, story, save data, project settings, import settings, or Android permissions changed.
- No claim is made that any optional archive has a known author, a permissive licence, or Godot compatibility.
- No new textures or audio were added, so this change adds no runtime memory or APK payload.
- This is not a replacement for the existing asset manifest or provenance ledger; it is a dated intake audit to make the unresolved archive set explicit.

## Next acceptance step

Review the archive origins and licences from authoritative sources, then update the central manifest/provenance/credits in coordination with active art PR #157. Only after rights review should an individual, justified subset be extracted, optimized, integrated into an existing runtime scene, and validated with Godot import plus Android visual/performance evidence.


## Production update — 29 December 2026

### Exact-head CI review

Reviewed PR #217 head `e3460d9b557007a7c722e428efc033ca1ecdcfe3` and its pull-request workflows:

- Project Health Audit run [52239181078](https://github.com/ninjun42215-gif/KindleWake/actions/runs/52239181078): passed.
- Version Sync run [52239181201](https://github.com/ninjun42215-gif/KindleWake/actions/runs/52239181201): passed.
- Workflow YAML Lint run [52239181118](https://github.com/ninjun42215-gif/KindleWake/actions/runs/52239181118): passed.
- Android APK run [52239181195](https://github.com/ninjun42215-gif/KindleWake/actions/runs/52239181195): failed at emulator install/launch process-liveness. Godot import, headless scene smoke, strict tests, APK export and APK artifact upload completed successfully first.

The emulator log review in QA PR #214 reports a black screenshot and a GLES3 shader-link error: fragment shader active uniforms exceeded `GL_MAX_FRAGMENT_UNIFORM_VECTORS` (261). It also reports a global shader-variable buffer-size warning above the emulator-reported 16384-byte maximum. See [QA evidence/comment on PR #214](https://github.com/ninjun42215-gif/KindleWake/pull/214#issuecomment-8146846666) and [the exact failed run's diagnostic artifact](https://github.com/ninjun42215-gif/KindleWake/actions/runs/52239181195/artifacts/18026882616).

The job log separately shows malformed `cmd overlay enable-exclusive` shell output. Do not treat that warning as the proven cause of the renderer failure. The app initially reports Android activity launch status `ok`, then is no longer alive at the 30-second process check. This is emulator evidence, not physical-device evidence.

No renderer setting or shader was changed in this asset-audit PR. The offending shader/material/light path still needs isolation on the same API 35 SwiftShader target before a runtime fix is proposed.

### Asset-ledger documentation conflict found

The main-branch `Kindlewake/data/asset_provenance.json` currently records `voxel-building-packs` as `used_in_game: false` and `release_blocker: false`. However, `Kindlewake/docs/PROJECT_HEALTH_AUDIT.md` says the voxel building packs are a used pack with unverified rights and remain a release blocker.

These statements conflict. Reconcile the health-audit prose with the authoritative runtime references and current provenance ledger; do not resolve the discrepancy by changing the ledger to mark assets unused unless runtime references and the health-audit implementation support that conclusion. This is separate from the 26 optional archives, which remain unverified and unused.

### Scope reaffirmed

This update is documentation-only. No archive was extracted/imported; no scene, renderer, gameplay, save, project setting, Android permission, or asset import configuration changed. The PR remains draft pending review, central-ledger coordination with PR #157, and Android runtime investigation.


## Production revalidation — 30 December 2026

### Exact current PR head and workflow results

At the start of this 30 December revalidation, PR #217 head was `8d84cdb7bc720b336040776c09092006ec1e643f`. The GitHub Actions records for that head's pull-request event show:

- [Workflow YAML Lint #52468341434](https://github.com/ninjun42215-gif/KindleWake/actions/runs/52468341434): **passed**.
- [Project Health Audit #52468341349](https://github.com/ninjun42215-gif/KindleWake/actions/runs/52468341349): **passed**.
- [Synchronize Project Version #52468341467](https://github.com/ninjun42215-gif/KindleWake/actions/runs/52468341467): **passed**.
- [Build Android APK #52468341489](https://github.com/ninjun42215-gif/KindleWake/actions/runs/52468341489): **failed** at the emulator install/launch process-liveness step. Godot import, headless scene smoke, strict tests, APK export and APK upload completed successfully before that step. The release-attachment job was skipped.

The workflow result is not Android visual acceptance. The failure remains associated with the open [Issue #211](https://github.com/ninjun42215-gif/KindleWake/issues/211); no renderer fix or physical-device qualification is claimed by this PR.

### Related visual branch revalidation

[PR #209](https://github.com/ninjun42215-gif/KindleWake/pull/209) remains open and draft, based on PR #169, which depends on PR #167. Its exact recorded head `e646afcab7b4e183b78b604050c151cfc54b17e2` has successful pull-request workflows:

- [Dungeon Environment Art Validation #52068476563](https://github.com/ninjun42215-gif/KindleWake/actions/runs/52068476563): **passed**.
- [Workflow YAML Lint #52068476534](https://github.com/ninjun42215-gif/KindleWake/actions/runs/52068476534): **passed**.

These are headless/CI results. They do not replace editor screenshots, a ten-map interaction walkthrough, mobile viewport review or physical Android testing. Preserve the dependency order #167 → #169 → #209.

### Scope reaffirmed

No optional archive was extracted, imported or licensed by this revalidation. No runtime code, scenes, asset files, project settings, save data or Android permissions changed. Main was not modified. Keep this PR draft until its documentation is reviewed and the separate visual/runtime acceptance gates are satisfied.


### Follow-up documentation commit

This 30 December revalidation was committed as `b715b2c70d596472ac9fc0867780d9a809888b26` ([commit](https://github.com/ninjun42215-gif/KindleWake/commit/b715b2c70d596472ac9fc0867780d9a809888b26)). The GitHub workflow-run lookup for that documentation commit returned no push or pull-request runs at the time of inspection. Therefore the four workflow results above are explicitly tied to the preceding head `8d84cdb7bc720b336040776c09092006ec1e643f`, not represented as checks on this follow-up commit. The update changes documentation only.


## Production revalidation — 31 December 2026

### Live repository and PR state

The live repository still reports `main` at `13f66ec19476c9af5ed2b5c81af95e4d8a026876` (the 19 November 2026 main commit). PR #217 remains open and draft on `art/optional-asset-provenance-audit-2026-12-28`, head `79d077f606f16c7f0383c237a77cb360cf4ed23f`. The branch compares as 5 commits ahead / 0 behind main; its diff remains limited to this intake audit and the project-health documentation correction. No merge or main write was performed.

### Exact-head workflows — PR #217

GitHub's pull-request workflow-run listing for head `79d077f606f16c7f0383c237a77cb360cf4ed23f` returned:

- [Synchronize Project Version #52693744343](https://github.com/ninjun42215-gif/KindleWake/actions/runs/52693744343): **passed**.
- [Project Health Audit #52693744357](https://github.com/ninjun42215-gif/KindleWake/actions/runs/52693744357): **passed**.
- [Workflow YAML Lint #52693744367](https://github.com/ninjun42215-gif/KindleWake/actions/runs/52693744367): **passed**.
- [Build Android APK #52693744361](https://github.com/ninjun42215-gif/KindleWake/actions/runs/52693744361): **failed** at emulator runtime/process-liveness. Import, scene smoke (20 scenes / zero failures), strict tests (1,009 checks / zero failures), balance report, APK export and signature validation completed first. The captured emulator frame is black and the log contains the repeated GLES3 fragment-uniform link failure documented in [Issue #211](https://github.com/ninjun42215-gif/KindleWake/issues/211).

These are exact-head workflow results for the current PR head; they do not constitute Android visual acceptance or physical-device qualification.

### 31 December source-audit update for Android issue #211

The latest issue comment, posted 31 December, reports a recursive main-tree review: 398 entries, no standalone `.gdshader`, `.shader`, `.tres`, or `.material` resources, and inconclusive GitHub code-search results for shader/global-uniform terms. `project.godot` selects GL Compatibility for desktop and mobile and has no explicit global shader buffer override. Inline scene resources and engine-generated CanvasItem shader variants remain possible; the failing shader/material specialization has not been isolated.

Do not lower the global shader buffer setting, change renderers, strip scene content, or claim a fix until the generated shader variant is captured and reproduced. The emulator overlay-command warning remains a separate runner defect. No shader, renderer, scene, gameplay or project-setting change is made by this art-intake PR.

See [31 December engineering audit comment](https://github.com/ninjun42215-gif/KindleWake/issues/211#issuecomment-8242468926).

### Visual branch evidence and acceptance gap

[PR #209](https://github.com/ninjun42215-gif/KindleWake/pull/209) remains open/draft on the architecture dependency chain #167 → #169 → #209. Its recorded head `e646afcab7b4e183b78b604050c151cfc54b17e2` has successful [Dungeon Environment Art Validation #52068476563](https://github.com/ninjun42215-gif/KindleWake/actions/runs/52068476563) and [Workflow YAML Lint #52068476534](https://github.com/ninjun42215-gif/KindleWake/actions/runs/52068476534). These are headless CI results only. No in-editor screenshots, visual walkthrough, mobile viewport review or physical-device test was performed in this run.

### Scope

This update is documentation-only. The 26 optional archives remain unverified and unused. No binary asset was extracted or imported; no runtime art, scene, script, data, save schema, import setting, renderer setting, Android permission or main-branch content was changed. No runtime or device verification is claimed.
