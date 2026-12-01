# Boss portrait set — provenance and runtime contract

**Date:** 1 December 2026  
**Project:** KindleWake · Godot 4.2.2 · GL Compatibility · Android  
**Author:** KindleWake project, original vector artwork authored for this repository.

## Included artwork

| Runtime ID | Character | Visual identity |
|---|---|---|
| `boss_hollow_hart` | The Hollow Hart | Antlered heartwood guardian, amber eyes, bark and moss |
| `boss_drowned_crown` | Admiral Veyr, the Drowned Crown | Salt-weathered admiral, wave crown, sea-glass and naval coat |
| `boss_ash_regent` | Kharzug the Ash Regent | Broad ash ogre, broken iron crest, ember fissures and tusks |
| `boss_pale_matriarch` | The Pale Matriarch | Veiled grave-weaver, bone crown, spindle and muted violet vestments |
| `boss_briar_sovereign` | The Briar Sovereign | Bark colossus, thorn crown, moss mantle and seed-heart |
| `boss_star_eater` | The Star-Eater | Astral construct, constellation mask and orbit geometry |
| `boss_last_cantor` | The Last Cantor | Memory-bound duelist, silver hair, ceremonial half-mask |
| `ash_bailiff` | The Ash Bailiff | Stern warrant enforcer, dark mantle, iron collar and pale retired seal |

Hask Gravelteeth retains the existing `hask_gravelteeth.svg` portrait because the convoy champion is the same named character; no duplicate portrait was created.

## Source and rights

- All eight new portraits are original project-authored SVG geometry.
- No third-party sprite pack, screenshot, game character, photograph, font, raster embed, generated external image, icon library or linked resource is used.
- No external URLs, scripts, filters, masks, `foreignObject`, or embedded raster images are present.
- Rights status: original KindleWake project content; no third-party licence dependency.

## Technical contract

- Canvas: **384 × 384 SVG pixels** per portrait.
- Format: UTF-8 SVG using paths, circles, ellipses, lines, polygons and linear/radial gradients.
- Runtime: loaded through the existing `PortraitResolver`; no new plugin or autoload.
- Timeline display: 58 × 58 logical pixels, aspect-preserving.
- Commander identity is gated by the pure `scripts/ui/boss_portrait_resolver.gd` helper. It accepts exact character-ID matches and the documented Hask alias only; it rejects unrelated shared portrait IDs.
- Raw RGBA8 planning estimate: 384 × 384 × 4 = **589,824 bytes (576 KiB) per portrait**; all eight resident would be about **4.5 MiB** before mipmaps, driver overhead or SVG-import cache effects. This is an estimate, not measured VRAM.
- Portraits are static. No animation, shader, per-frame allocation or audio dependency is added.

## Integration behavior

- Seven regional boss records and the Ash Bailiff receive explicit character-specific portrait IDs.
- The Act I Hask commander uses the existing Gravelteeth portrait through one documented alias.
- Enemy commanders use their portrait only when the portrait ID explicitly matches the character ID (or the Hask alias). Ordinary enemy units retain the existing compact archetype-atlas timeline treatment.
- Existing protagonist/companion portrait resolution remains unchanged.
- Battle roster sprites, combat stats, boss phases, maps, encounter rules, save schema and story text are unchanged.

## Verification gate

Godot 4.2.2 import, headless scene smoke, strict project tests, exact-head workflow results, editor screenshot inspection and physical Android display/memory checks must be reviewed before merge. The 4.5 MiB figure is a planning estimate only.
