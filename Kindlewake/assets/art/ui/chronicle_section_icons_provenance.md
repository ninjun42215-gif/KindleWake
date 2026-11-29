# Chronicle of Houses section icon atlas — provenance

- **Asset:** `chronicle_section_icons.svg`
- **Author:** KindleWake project (original project-authored vector geometry)
- **Source:** Created in this repository for the Chronicle of Houses interface.
- **Third-party material:** None. No external image, font, icon pack, shader, library or generated third-party asset is embedded.
- **License status:** Original project content; no third-party licence dependency.
- **Dimensions:** 384 × 32 SVG; twelve 32 × 32 cells in a single horizontal strip.
- **Runtime use:** `scripts/ui/chronicle_house_scene.gd` loads the atlas once and displays twelve mapped regions at 22–26 logical pixels. The first cell is reused as the screen's family-record seal.
- **Memory planning:** 384 × 32 × 4 = 49,152 bytes (48 KiB) for an uncompressed RGBA8 base raster before mipmaps/driver overhead. This is a planning estimate, not measured Godot import or device VRAM.
- **Compatibility:** Plain SVG paths, circles and strokes; no filters, external references, embedded raster images, scripts or font dependencies. Intended for Godot 4.2.2.
- **Preservation:** UI presentation only. No Chronicle unlock rules, family data, titles, diplomacy, succession, save fields, story or progression logic are changed.
