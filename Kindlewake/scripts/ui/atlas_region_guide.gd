extends VBoxContainer
## Scrollable, data-driven regional dossiers for the campaign atlas.
## All marks are original project-authored vector geometry.

const REGION_BIOME_ATLAS: Texture2D = preload("res://assets/art/atlas/region_biome_marks.svg")
const CELL_SIZE := 64.0
const REGION_ICON_CELLS: Dictionary = {
    "sethmarch": 0,
    "orrowen_weald": 1,
    "vessmoor_plains": 2,
    "quillon_heights": 3,
    "tarnholt_cloisters": 7,
    "brennhallow_highlands": 3,
    "aurelmont": 8,
    "brinegate_coast": 4,
    "isles_of_vey": 4,
    "kelpward": 4,
    "deepwake_reach": 4,
    "serekh_desert": 5,
    "kharad_steppe": 2,
    "obsidian_crown": 9,
    "glasswind_coast": 4,
    "skeld_tundra": 6,
    "aurora_reach": 6,
    "old_nhal": 3,
    "frostcairn_coast": 6,
    "thorncrown": 1,
    "mossglass_fen": 0,
    "wildmere": 1,
    "crownroot_basin": 1,
    "meridian_coast": 4,
    "ironvale": 8,
    "stormbreak": 10,
    "nine_spires": 10,
    "blueglass_fjord": 6,
    "aurora_shelf": 6,
    "long_night": 7,
    "sevenfold_meridian": 7
}

func _ready() -> void:
    size_flags_horizontal = Control.SIZE_EXPAND_FILL
    mouse_filter = Control.MOUSE_FILTER_IGNORE
    texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
    add_theme_constant_override("separation", 6)


static func icon_cell_for_region(region_id: String) -> int:
    return int(REGION_ICON_CELLS.get(region_id, -1))


static func region_link_label(link_id: String, continents: Array) -> String:
    for continent_value in continents:
        if typeof(continent_value) != TYPE_DICTIONARY:
            continue
        var continent: Dictionary = continent_value
        for region_value in continent.get("regions", []):
            if typeof(region_value) != TYPE_DICTIONARY:
                continue
            var region: Dictionary = region_value
            if str(region.get("id", "")) == link_id:
                return str(region.get("name", link_id))
    return link_id.replace("_", " ").capitalize()


func set_continent(continent: Dictionary, all_continents: Array = []) -> void:
    for child in get_children():
        remove_child(child)
        child.free()

    var viewport_size: Vector2 = get_viewport_rect().size
    var compact: bool = viewport_size.x < 800.0 or viewport_size.y > viewport_size.x
    var regions: Array = continent.get("regions", [])

    var heading := Label.new()
    heading.text = "REGIONAL FIELD GUIDE  ·  %02d REGIONS" % regions.size()
    heading.add_theme_font_size_override("font_size", 12 if compact else 14)
    heading.add_theme_color_override("font_color", Color("#e4c991"))
    heading.mouse_filter = Control.MOUSE_FILTER_IGNORE
    add_child(heading)

    var separator := HSeparator.new()
    separator.mouse_filter = Control.MOUSE_FILTER_IGNORE
    add_child(separator)

    if regions.is_empty():
        var empty := Label.new()
        empty.text = "No regional records are charted for this continent."
        empty.add_theme_color_override("font_color", Color("#a8b5b7"))
        empty.mouse_filter = Control.MOUSE_FILTER_IGNORE
        add_child(empty)
        return

    for region_value in regions:
        if typeof(region_value) != TYPE_DICTIONARY:
            continue
        add_child(_build_region_card(region_value, all_continents, compact))


func _build_region_card(region: Dictionary, all_continents: Array, compact: bool) -> PanelContainer:
    var card := PanelContainer.new()
    card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    card.mouse_filter = Control.MOUSE_FILTER_IGNORE

    var style := StyleBoxFlat.new()
    style.bg_color = Color("#21343c")
    style.border_color = Color("#6b6048")
    style.set_border_width_all(1)
    style.set_corner_radius_all(6)
    style.set_content_margin_all(7 if compact else 9)
    card.add_theme_stylebox_override("panel", style)

    var content := VBoxContainer.new()
    content.mouse_filter = Control.MOUSE_FILTER_IGNORE
    content.add_theme_constant_override("separation", 3)
    card.add_child(content)

    var header := HBoxContainer.new()
    header.mouse_filter = Control.MOUSE_FILTER_IGNORE
    header.add_theme_constant_override("separation", 8)
    content.add_child(header)

    var icon_frame := PanelContainer.new()
    icon_frame.custom_minimum_size = Vector2(42, 42)
    icon_frame.mouse_filter = Control.MOUSE_FILTER_IGNORE
    var icon_style := StyleBoxFlat.new()
    icon_style.bg_color = Color("#172832")
    icon_style.border_color = Color("#85734e")
    icon_style.set_border_width_all(1)
    icon_style.set_corner_radius_all(5)
    icon_frame.add_theme_stylebox_override("panel", icon_style)
    header.add_child(icon_frame)

    var region_id := str(region.get("id", ""))
    var cell_index := icon_cell_for_region(region_id)
    if cell_index >= 0:
        var icon := TextureRect.new()
        var atlas_region := AtlasTexture.new()
        atlas_region.atlas = REGION_BIOME_ATLAS
        atlas_region.region = Rect2(float(cell_index) * CELL_SIZE, 0.0, CELL_SIZE, CELL_SIZE)
        icon.texture = atlas_region
        icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
        icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
        icon.custom_minimum_size = Vector2(38, 38)
        icon.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
        icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
        icon_frame.add_child(icon)

    var title_stack := VBoxContainer.new()
    title_stack.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    title_stack.mouse_filter = Control.MOUSE_FILTER_IGNORE
    title_stack.add_theme_constant_override("separation", 1)
    header.add_child(title_stack)

    title_stack.add_child(_make_label(str(region.get("name", region_id)), 14 if compact else 16, Color("#f0d49a")))
    title_stack.add_child(_make_label(str(region.get("biome", "Uncharted terrain")), 10 if compact else 12, Color("#8fb8b1")))

    content.add_child(_make_label("HUB  " + str(region.get("hub", "Unrecorded")), 11 if compact else 12, Color("#d9c99f")))
    content.add_child(_make_label("SETTLEMENTS  " + _join_values(region.get("towns", []), all_continents, false), 10 if compact else 11, Color("#c4d0ca")))
    content.add_child(_make_label("DUNGEONS  " + _join_values(region.get("dungeons", []), all_continents, false), 10 if compact else 11, Color("#c4d0ca")))
    content.add_child(_make_label("CONNECTIONS  " + _join_values(region.get("links", []), all_continents, true), 10 if compact else 11, Color("#d6b77d")))
    return card


func _make_label(value: String, font_size: int, tint: Color) -> Label:
    var label := Label.new()
    label.text = value
    label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    label.add_theme_font_size_override("font_size", font_size)
    label.add_theme_color_override("font_color", tint)
    label.mouse_filter = Control.MOUSE_FILTER_IGNORE
    return label


func _join_values(values: Array, all_continents: Array, resolve_links: bool) -> String:
    var parts := PackedStringArray()
    for value in values:
        var label := str(value)
        if resolve_links:
            label = region_link_label(label, all_continents)
        parts.append(label)
    return " · ".join(parts) if not parts.is_empty() else "None recorded"
