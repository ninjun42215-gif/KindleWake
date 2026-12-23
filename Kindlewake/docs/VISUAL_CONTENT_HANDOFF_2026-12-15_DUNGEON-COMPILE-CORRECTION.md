# Visual & Content QA Handoff — Dungeon Identity Compile Correction

Date: 2026-12-15

## Exact-head evidence reviewed

PR #209 head tested: `51ac59b1d00eb65d706da0119cf2ecf0430d754b`.

- [Dungeon Environment Art Validation #5](https://github.com/ninjun42215-gif/KindleWake/actions/runs/49230188472) reached Godot 4.2.2, clean editor import and the strict project regression.
- The run failed because strict GDScript typing treated the inferred local `mixed` as Variant at `scripts/ui/dungeon_environment_style.gd:86`; warnings are errors in this project.
- The same run also recorded two failed pre-existing regional architecture assertions: deterministic clay/slate roof variants and eight town facade variants. They are outside this dungeon helper and must be investigated against the architecture parent PR, not silently altered in this visual child.
- The failed helper parse caused dependent LocalMap script compilation and palette calls to fail; those are downstream symptoms of the single parse error.

## Focused correction committed

Commit: `c228c215e4c619b397ac17f886b93fe211ce0523`

Changed only `Kindlewake/scripts/ui/dungeon_environment_style.gd`:
- Explicitly type the deterministic hash-mix local as `int`.
- Use Godot's integer absolute helper `absi()` to avoid Variant inference.
- Preserve the deterministic formula, palette values, map data and renderer behavior.

## Required verification

Run the exact-head Godot 4.2.2 clean import and strict test suite. Confirm:
1. The dungeon helper and LocalMap scripts parse without warnings.
2. All ten dungeon palettes and renderer assertions pass.
3. The two regional architecture variant assertions are investigated against the stacked parent (#169) and either pass on the correct dependency head or are separately reported with evidence.

No claim of a successful rerun is made in this handoff. Editor screenshots at landscape/portrait/compact-phone sizes, in-game entry/exit walkthroughs and physical Android rendering/frame-pacing remain outstanding.

No external assets, textures, shaders, fonts, audio or uncertain licences were added. No story, lore, map geometry, save data, encounters or gameplay rules were changed. No merge, force-push or main-branch write.
