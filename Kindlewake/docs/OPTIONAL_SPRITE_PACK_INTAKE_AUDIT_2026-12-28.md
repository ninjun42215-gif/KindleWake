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
