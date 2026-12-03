# KindleWake launcher icon — provenance and import specification

- Production artwork: icon.svg, icon_main_192.svg, icon_foreground.svg, icon_background.svg.
- Generated Android rasters: icon.png (512×512), icon_main_192.png (192×192), icon_fg_432.png and icon_bg_432.png (432×432).
- Design: original KindleWake flaming-sword mark elevated with a sevenfold brass halo, steel blade, warm ember flame, leather grip and deep blue-green field.
- Authoring: original project-authored SVG geometry. No third-party game art, icon pack, font, image or source asset is embedded.
- External dependencies: none in the artwork. The deterministic build-time rasterizer is Pillow 13.0.0; it is used only by build/validation scripts and is not a runtime dependency.
- Godot compatibility target: Godot 4.2.2, GL Compatibility. Android export preset uses PNG raster outputs because strict APK preflight requires PNG launcher resources. SVG remains the editable source of truth.
- Dimensions: project icon 512×512; legacy Android launcher icon 192×192; adaptive foreground and background 432×432.
- Adaptive safe area: foreground emblem is scaled to 64% and centered, keeping the ring/sword within the Android adaptive-icon central safe area.
- Memory planning: generated raster base sizes are 1 MiB for 512² RGBA8, 144 KiB for 192², and 729 KiB per 432² RGBA8 layer. These are decoded base-raster estimates, not measured device residency. Launcher artwork is export metadata, not a gameplay texture.
- Runtime integration: project.godot continues to reference icon.svg; Android export preset references icon_main_192.png, icon_fg_432.png and icon_bg_432.png, generated from matching SVG sources by tools/make_icon.py.
- Validation: dedicated workflow generates PNGs, checks PNG signatures/IHDR dimensions and size budgets, validates SVG source dimensions/external-resource policy and verifies exact Godot/export references.
- Preservation: no game version, save schema, gameplay, story, character, permission, Android package or version-code setting changes.
