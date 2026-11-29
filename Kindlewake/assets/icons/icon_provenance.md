# KindleWake launcher icon — provenance and import specification

- **Production assets:** `icon.svg`, `icon_main_192.svg`, `icon_foreground.svg`, `icon_background.svg`.
- **Design:** the existing KindleWake flaming-sword mark is retained and elevated with a sevenfold brass halo, steel blade, warm ember flame, leather grip and deep blue-green field.
- **Authoring:** original project-authored SVG geometry created for KindleWake. A project-generated concept exploration informed the composition; no third-party game art, icon pack, font, image, or source asset is embedded.
- **External dependencies:** none. No external URLs, raster embeds, scripts, filters, or font references.
- **Godot compatibility target:** Godot 4.2.2, GL Compatibility. Uses SVG paths, circles, ellipses and linear/radial gradients only.
- **Dimensions:** project icon 512×512; legacy Android launcher icon 192×192; adaptive foreground and background 432×432.
- **Adaptive safe area:** the foreground emblem is scaled to 64% and centered, keeping the ring/sword within the Android adaptive-icon central safe area.
- **Memory planning:** source vectors are small text resources. If rasterized at source dimensions as RGBA8, the 512² project icon is 1 MiB and each 432² adaptive layer is 729 KiB; the 192² legacy icon is 144 KiB. These are worst-case base-raster estimates, not measured Godot import or device residency. Launcher artwork is export metadata, not a texture loaded by gameplay scenes.
- **Runtime integration:** `project.godot` points to `icon.svg`; Android export preset points to the dedicated 192px and 432px SVG variants.
- **Preservation:** no game version, save schema, gameplay, story, character, permission, or Android package setting changes.
