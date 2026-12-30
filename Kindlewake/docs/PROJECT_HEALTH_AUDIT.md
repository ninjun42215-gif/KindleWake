# Project Health Audit — coverage and interpretation

The audit is read-only. It checks JSON parseability, project inventory, project/README/Android export version drift, positive Android version-code configuration, root workflow placement, rune-data shape/count/kind totals, and the asset-credit/provenance ledgers.

## Asset provenance and release gate

Maintain `Kindlewake/data/asset_provenance.json` alongside `assets/art/CREDITS.md`. Each asset entry records its identifier, name, source reference/URL when known, author, licence, evidence, status and whether it is used in game. Never invent a source URL or mark a pack verified without authoritative licence evidence.

The current main-branch provenance ledger marks the legacy voxel-building packs `used_in_game: false` and `release_blocker: false`. The art credits and asset manifest also state that the legacy PNGs are retained only as historical files and that original KindleWake SVG settlement illustrations replace them at runtime. Do not describe the voxel-building packs as a currently used release blocker unless a runtime reference is found and the ledger is updated with evidence. The free Soldier/Orc subset of Tiny RPG Character Asset Pack 01 is linked to the author's official page and its game-use/modification terms are recorded; standalone redistribution of that source pack remains prohibited. Unused packs with unknown or restrictive licences are not used-game release blockers. Project-authored artwork is recorded separately. The separate optional sprite-pack intake audit documents 26 additional archives that remain unverified and must not be extracted or integrated until their rights are established.

Normal audit mode returns non-zero for errors and reports warnings without failing. Run `python3 Kindlewake/tools/project_health_audit.py --root . --output health-audit --fail-on-warnings` as a strict pre-release gate; this returns non-zero if any warning remains. Do not treat a clean report as proof that a third-party licence is valid—the ledger still needs authoritative evidence and human review.

## Rune inventory

The audit counts definitions and reports totals by `kind`, then fails on entries missing an object, display name or kind. This is a structural check only; it does not prove that rune effects are implemented, balanced, reachable in gameplay or compatible with old saves.

## Scope limits

The audit does not run Godot, inspect all GDScript semantics, render/test scenes, verify external licence terms, or certify Android device compatibility. Treat warnings as review work, not as CI proof of release readiness.


## 2026-12-30 provenance wording correction

This section corrects the stale voxel-pack paragraph above's former interpretation: the authoritative main-branch JSON ledger marks the legacy voxel-building pack unused and non-blocking, and the art credits/asset manifest record that original SVG settlement art replaced its runtime use. The structural audit script reports unverified *used* assets from `asset_provenance.json`; it does not infer runtime use from retained archive files. The 26 optional archives are separately inventoried in `OPTIONAL_SPRITE_PACK_INTAKE_AUDIT_2026-12-28.md` and remain unverified/unused. Recheck runtime references and keep the JSON ledger, credits and this document synchronized when future assets are integrated.
