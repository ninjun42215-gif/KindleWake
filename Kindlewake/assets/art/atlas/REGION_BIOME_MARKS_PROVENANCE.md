# Regional biome mark atlas — provenance and import budget

## Ownership and rights

- **Creator:** original KindleWake visual-content production, 29 November 2026.
- **Source:** hand-authored SVG paths and geometric primitives in this repository.
- **Third-party material:** none.
- **External fonts, images, filters, scripts, embedded rasters or linked resources:** none.
- **Licence status:** project-authored original work; no third-party licence or attribution dependency.

These are regional navigation/biome symbols, not new house, faction, religious or canonical heraldic insignia.

## Source and runtime contract

- Source file: `region_biome_marks.svg`
- SVG dimensions/viewBox: **704 × 64**
- Atlas: **11 horizontal cells**, each **64 × 64**
- Cells: marsh, forest, plains, highland, coast, desert, frost, sanctum, city/forge, volcanic, storm
- Runtime loader: `scripts/ui/atlas_region_guide.gd`
- Runtime selection: explicit stable region-ID mapping; no display-name or list-index inference
- Display size: **38 × 38 logical px** inside a 42 px framed medallion
- Filtering: linear
- Loading: one preloaded shared texture; per-card `AtlasTexture` regions

## Memory and performance budget

- RGBA8 base-raster estimate: 704 × 64 × 4 = **180,224 bytes (176 KiB)** before mipmaps, driver alignment and Godot import overhead.
- This is a planning estimate, **not measured VRAM residency or final imported texture size**.
- Only the selected continent's 4–7 region cards are built at a time.
- Cards are rebuilt on continent selection, not per frame.
- No shaders, timers, animation loops, network calls, external dependencies or gameplay-state writes are introduced.
- Decorative controls use `MOUSE_FILTER_IGNORE` so the existing side-panel ScrollContainer remains responsible for touch scrolling.

## Validation gates

- Verify SVG/XML parsing and 11-cell geometry.
- Verify all 31 current region IDs map to cells 0–10.
- Verify route IDs resolve to authored region names where available and remain readable transport labels otherwise.
- Run Godot 4.2.2 import and `tests/scene_smoke_test.gd`.
- Inspect all seven continent dossiers in portrait and landscape editor viewports.
- Verify touch scrolling on a physical Android device; measure imported texture size and frame pacing there.

Do not claim editor, emulator or physical-device visual approval from source inspection alone.
