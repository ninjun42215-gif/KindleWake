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

var _brief_body: VBoxContainer
var _brief_toggle: Button


func _ready() -> void:
    size_flags_horizontal = Control.SIZE_EXPAND_FILL
    mouse_filter = Control.MOUSE_FILTER_IGNORE
    texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
    add_theme_constant_override("separation", 7)


static func icon_cell_for_region(region_id: String) -> int:
    return int(REGION_ICON_CELLS.get(region_id, -1))


static func has_complete_continent_brief(continent: Dictionary) -> bool:
    for key in ["climate", "ruling_power", "conflict", "campaign_hook"]:
        if str(continent.get(key, "")).strip_edges().is_empty():
            return false
    return true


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
    var readable := link_id.replace("_", " ")
    if readable.is_empty():
        return readable
    return readable.left(1).to_upper() + readable.substr(1)


func set_continent(continent: Dictionary, all_continents: Array = []) -> void:
    for child in get_children():
        remove_child(child)
        child.free()
    _brief_body = null
    _brief_toggle = null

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

    add_child(_build_continent_brief(continent, compact))

    if regions.is_empty():
        var empty := Label.new()
        empty.text = "No regional records are charted for this continent."
        empty.add_theme_color_override("font_color", Color("#a8b5b7"))
        empty.mouse_filter = Control.MOUSE_FILTER_IGNORE
        add_child(empty)
        return

    for index in range(regions.size()):
        var region_value: Variant = regions[index]
        if typeof(region_value) != TYPE_DICTIONARY:
            continue
        var region: Dictionary = region_value
        add_child(_build_region_card(region, all_continents, compact, index + 1))


func _build_continent_brief(continent: Dictionary, compact: bool) -> PanelContainer:
    var panel := PanelContainer.new()
    panel.name = "ContinentBrief"
    panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    panel.mouse_filter = Control.MOUSE_FILTER_IGNORE

    var style := StyleBoxFlat.new()
    style.bg_color = Color("#182a33")
    style.border_color = Color("#8a754f")
    style.set_border_width_all(1)
    style.set_corner_radius_all(7)
    style.set_content_margin_all(7 if compact else 9)
    panel.add_theme_stylebox_override("panel", style)

    var stack := VBoxContainer.new()
    stack.mouse_filter = Control.MOUSE_FILTER_IGNORE
    stack.add_theme_constant_override("separation", 5)
    panel.add_child(stack)

    _brief_toggle = Button.new()
    _brief_toggle.name = "BriefToggle"
    _brief_toggle.text = "CONTINENT BRIEF  ·  SHOW"
    _brief_toggle.custom_minimum_size = Vector2(0, 42)
    _brief_toggle.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    _brief_toggle.add_theme_font_size_override("font_size", 12 if compact else 13)
    _brief_toggle.add_theme_color_override("font_color", Color("#e4c991"))
    _brief_toggle.mouse_filter = Control.MOUSE_FILTER_PASS
    _brief_toggle.pressed.connect(_on_brief_toggle_pressed)
    stack.add_child(_brief_toggle)

    _brief_body = VBoxContainer.new()
    _brief_body.name = "BriefBody"
    _brief_body.visible = false
    _brief_body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    _brief_body.mouse_filter = Control.MOUSE_FILTER_IGNORE
    _brief_body.add_theme_constant_override("separation", 6)
    stack.add_child(_brief_body)

    _add_brief_entry(_brief_body, "Climate", "CLIMATE", str(continent.get("climate", "Unrecorded")), compact)
    _add_brief_entry(_brief_body, "RulingPower", "RULING POWER", str(continent.get("ruling_power", "Unrecorded")), compact)
    _add_brief_entry(_brief_body, "Conflict", "CURRENT CONFLICT", str(continent.get("conflict", "Unrecorded")), compact)
    _add_brief_entry(_brief_body, "CampaignHook", "CAMPAIGN THREAD", str(continent.get("campaign_hook", "Unrecorded")), compact)
    return panel


func _on_brief_toggle_pressed() -> void:
    if _brief_body == null or _brief_toggle == null:
        return
    _brief_body.visible = not _brief_body.visible
    _brief_toggle.text = "CONTINENT BRIEF  ·  HIDE" if _brief_body.visible else "CONTINENT BRIEF  ·  SHOW"


func _add_brief_entry(parent: VBoxContainer, node_name: String, heading_text: String, value_text: String, compact: bool) -> void:
    var entry := VBoxContainer.new()
    entry.name = node_name
    entry.mouse_filter = Control.MOUSE_FILTER_IGNORE
    entry.add_theme_constant_override("separation", 1)

    var heading := Label.new()
    heading.name = "Heading"
    heading.text = heading_text
    heading.add_theme_font_size_override("font_size", 10 if compact else 11)
    heading.add_theme_color_override("font_color", Color("#8fb8b1"))
    heading.mouse_filter = Control.MOUSE_FILTER_IGNORE
    entry.add_child(heading)

    var value := Label.new()
    value.name = "Value"
    value.text = value_text
    value.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    value.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    value.add_theme_font_size_override("font_size", 12 if compact else 13)
    value.add_theme_color_override("font_color", Color("#d7dfd8"))
    value.mouse_filter = Control.MOUSE_FILTER_IGNORE
    entry.add_child(value)
    parent.add_child(entry)


func _build_region_card(region: Dictionary, all_continents: Array, compact: bool, region_number: int) -> PanelContainer:
    var card := PanelContainer.new()
    card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    card.mouse_filter = Control.MOUSE_FILTER_IGNORE

    var style := StyleBoxFlat.new()
    style.bg_color = Color("#21343c")
    style.border_color = Color("#81704f")
    style.set_border_width_all(1)
    style.set_corner_radius_all(7)
    style.set_content_margin_all(8 if compact else 10)
    card.add_theme_stylebox_override("panel", style)

    var content := VBoxContainer.new()
    content.mouse_filter = Control.MOUSE_FILTER_IGNORE
    content.add_theme_constant_override("separation", 6)
    card.add_child(content)

    var header := HBoxContainer.new()
    header.mouse_filter = Control.MOUSE_FILTER_IGNORE
    header.add_theme_constant_override("separation", 9)
    content.add_child(header)

    var icon_frame := PanelContainer.new()
    icon_frame.custom_minimum_size = Vector2(44, 44)
    icon_frame.mouse_filter = Control.MOUSE_FILTER_IGNORE
    var icon_style := StyleBoxFlat.new()
    icon_style.bg_color = Color("#172832")
    icon_style.border_color = Color("#9a8055")
    icon_style.set_border_width_all(1)
    icon_style.set_corner_radius_all(6)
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
        icon.custom_minimum_size = Vector2(40, 40)
        icon.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
        icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
        icon_frame.add_child(icon)

    var title_stack := VBoxContainer.new()
    title_stack.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    title_stack.mouse_filter = Control.MOUSE_FILTER_IGNORE
    title_stack.add_theme_constant_override("separation", 1)
    header.add_child(title_stack)

    title_stack.add_child(_make_label("REGION %02d" % region_number, 10 if compact else 11, Color("#8fa9a8")))
    title_stack.add_child(_make_label(str(region.get("name", region_id)), 15 if compact else 17, Color("#f0d49a")))
    title_stack.add_child(_make_label(str(region.get("biome", "Uncharted terrain")), 11 if compact else 12, Color("#8fb8b1")))

    var hub_panel := PanelContainer.new()
    hub_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
    var hub_style := StyleBoxFlat.new()
    hub_style.bg_color = Color("#182831")
    hub_style.border_color = Color("#786746")
    hub_style.set_border_width_all(1)
    hub_style.set_corner_radius_all(5)
    hub_style.set_content_margin_all(6)
    hub_panel.add_theme_stylebox_override("panel", hub_style)

    var hub_row := HBoxContainer.new()
    hub_row.mouse_filter = Control.MOUSE_FILTER_IGNORE
    hub_row.add_theme_constant_override("separation", 8)
    hub_panel.add_child(hub_row)
    var hub_label := _make_label("REGIONAL HUB", 10 if compact else 11, Color("#8fb8b1"))
    hub_label.custom_minimum_size = Vector2(94, 0)
    hub_row.add_child(hub_label)
    var hub_name := _make_label(str(region.get("hub", "Unrecorded")), 12 if compact else 13, Color("#e4c991"))
    hub_name.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    hub_row.add_child(hub_name)
    content.add_child(hub_panel)

    var towns: Array = region.get("towns", [])
    var dungeons: Array = region.get("dungeons", [])
    var links: Array = region.get("links", [])
    _add_card_section(content, "SETTLEMENTS", towns, all_continents, false, compact, Color("#b8c9bd"))
    _add_card_section(content, "DUNGEONS", dungeons, all_continents, false, compact, Color("#c5c8c0"))
    _add_card_section(content, "CONNECTIONS", links, all_continents, true, compact, Color("#d6b77d"))
    return card


func _add_card_section(parent: VBoxContainer, heading: String, values: Array, all_continents: Array, resolve_links: bool, compact: bool, tint: Color) -> void:
    var section := VBoxContainer.new()
    section.mouse_filter = Control.MOUSE_FILTER_IGNORE
    section.add_theme_constant_override("separation", 1)

    var heading_label := _make_label("%s  ·  %d" % [heading, values.size()], 10 if compact else 11, Color("#8fb8b1"))
    section.add_child(heading_label)

    var value_label := _make_label(_join_values(values, all_continents, resolve_links), 12 if compact else 13, tint)
    section.add_child(value_label)
    parent.add_child(section)


func _make_label(value: String, font_size: int, tint: Color) -> Label:
    var label := Label.new()
    label.text = value
    label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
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
    return "  ·  ".join(parts) if not parts.is_empty() else "None recorded"
