extends SceneTree

const AtlasLayoutScript = preload("res://scripts/ui/atlas_layout.gd")
const AtlasCartographyLayerScript = preload("res://scripts/ui/atlas_cartography_layer.gd")
const AtlasRegionGuideScript = preload("res://scripts/ui/atlas_region_guide.gd")
## Loads every authored .tscn resource without starting gameplay.
## Run after the editor import pass: godot --headless --path . --script res://tests/scene_smoke_test.gd

var failures: int = 0
var scene_paths: Array[String] = []


func _initialize() -> void:
    var kw_script: Script = load("res://scripts/core/kw.gd") as Script
    if kw_script == null:
        failures += 1
        push_error("Could not parse the KW premium UX autoload script")
    else:
        print("  ok    premium UX autoload script parses")
    _collect_scenes("res://")
    scene_paths.sort()
    print("[scene smoke] Loading %d scenes" % scene_paths.size())
    for scene_path in scene_paths:
        var packed: Resource = load(scene_path)
        if packed is PackedScene:
            print("  ok    " + scene_path)
        else:
            failures += 1
            push_error("Could not load scene: " + scene_path)
    _test_atlas_cartography()
    call_deferred("_finish_scene_smoke")


func _finish_scene_smoke() -> void:
    _test_atlas_region_guide()
    print("Scene smoke: %d loaded, %d failures" % [scene_paths.size() - failures, failures])
    quit(0 if failures == 0 else 1)


func _collect_scenes(directory_path: String) -> void:
    var directory := DirAccess.open(directory_path)
    if directory == null:
        push_warning("Could not scan directory: " + directory_path)
        return
    directory.list_dir_begin()
    var entry := directory.get_next()
    while entry != "":
        if entry != "." and entry != ".." and not entry.begins_with("."):
            var child_path: String = directory_path.path_join(entry)
            if directory.current_is_dir():
                if entry not in ["dist", "build", "export"]:
                    _collect_scenes(child_path)
            elif entry.ends_with(".tscn"):
                scene_paths.append(child_path)
        entry = directory.get_next()
    directory.list_dir_end()


func _test_atlas_cartography() -> void:
    print("[atlas cartography]")
    var view_sizes: Array[Vector2] = [Vector2(1280, 720), Vector2(720, 1280), Vector2(360, 640)]
    var geometry_ok := true
    for view_size in view_sizes:
        var rect: Rect2 = AtlasLayoutScript.map_rect_for_size(view_size)
        var center: Vector2 = AtlasCartographyLayerScript.compass_center_for(view_size)
        var radius: float = AtlasCartographyLayerScript.compass_radius_for(view_size)
        if rect.size.x <= 0.0 or rect.size.y <= 0.0:
            geometry_ok = false
        if center.x - radius < rect.position.x or center.y - radius < rect.position.y:
            geometry_ok = false
        if center.x + radius > rect.end.x or center.y + radius > rect.end.y:
            geometry_ok = false
    if not geometry_ok:
        failures += 1
        push_error("Atlas compass geometry escaped the map frame in a supported viewport")
    else:
        print("  ok    atlas compass stays inside portrait, landscape and compact map frames")

    var packed := load("res://GlobalAtlas.tscn") as PackedScene
    var scene_ok := packed != null
    if scene_ok:
        var root := packed.instantiate()
        var layer := root.get_node_or_null("CartographyLayer") as Control
        scene_ok = layer != null
        if scene_ok:
            scene_ok = layer.mouse_filter == Control.MOUSE_FILTER_IGNORE and layer.z_index > 1
        root.free()
    if not scene_ok:
        failures += 1
        push_error("GlobalAtlas cartography layer is missing or can intercept map input")
    else:
        print("  ok    atlas cartography layer is present and input-transparent")



func _test_atlas_region_guide() -> void:
    print("[atlas region guide]")
    var file := FileAccess.open("res://data/continents.json", FileAccess.READ)
    if file == null:
        failures += 1
        push_error("Could not read continent records for the regional field guide")
        return
    var parsed: Variant = JSON.parse_string(file.get_as_text())
    file.close()
    if typeof(parsed) != TYPE_DICTIONARY:
        failures += 1
        push_error("Continent records are not a valid dictionary")
        return

    var continents: Array = parsed.get("continents", [])
    var region_total := 0
    var seen_ids: Dictionary = {}
    var mappings_valid := continents.size() == 7
    var briefs_valid := continents.size() == 7
    for continent_value in continents:
        if typeof(continent_value) != TYPE_DICTIONARY:
            mappings_valid = false
            briefs_valid = false
            continue
        var continent: Dictionary = continent_value
        if not AtlasRegionGuideScript.has_complete_continent_brief(continent):
            briefs_valid = false
        for region_value in continent.get("regions", []):
            if typeof(region_value) != TYPE_DICTIONARY:
                mappings_valid = false
                continue
            var region: Dictionary = region_value
            var region_id := str(region.get("id", ""))
            var cell_index: int = AtlasRegionGuideScript.icon_cell_for_region(region_id)
            if region_id == "" or seen_ids.has(region_id) or cell_index < 0 or cell_index >= 11:
                mappings_valid = false
            seen_ids[region_id] = true
            region_total += 1
    if not mappings_valid or region_total != 31:
        failures += 1
        push_error("Regional biome atlas must map seven continents and 31 unique region IDs")
    else:
        print("  ok    seven continents and all 31 unique region IDs map to biome cells")
    if not briefs_valid:
        failures += 1
        push_error("All seven continents must retain climate, ruling power, conflict and campaign-hook text")
    else:
        print("  ok    all seven continent briefs use complete authored world data")

    var named_link := AtlasRegionGuideScript.region_link_label("orrowen_weald", continents)
    var transport_link := AtlasRegionGuideScript.region_link_label("eldrimar_by_ship", continents)
    if named_link != "Orrowen Weald" or transport_link != "Eldrimar by ship":
        failures += 1
        push_error("Regional guide route labels mismatch: region=%s transport=%s" % [named_link, transport_link])
    else:
        print("  ok    authored region and transport links receive readable labels")

    var packed := load("res://GlobalAtlas.tscn") as PackedScene
    var atlas_root: Control = packed.instantiate() as Control if packed != null else null
    var integration_ok := atlas_root != null
    if not integration_ok:
        push_error("Could not instantiate GlobalAtlas for the regional guide integration test")
    if integration_ok:
        atlas_root.set_anchors_and_offsets_preset(Control.PRESET_TOP_LEFT)
        atlas_root.size = Vector2(720, 1280)
        root.add_child(atlas_root)
        var guide_node := _find_named_control(atlas_root, "RegionGuide")
        integration_ok = guide_node is VBoxContainer
        if not integration_ok:
            push_error("GlobalAtlas did not create a VBoxContainer named RegionGuide after entering the active scene tree")
        if integration_ok:
            for index in range(continents.size()):
                atlas_root.call("_select_continent", index)
                var regions: Array = continents[index].get("regions", [])
                if guide_node.get_child_count() != regions.size() + 3:
                    push_error("Continent %s built %d guide children; expected %d" % [str(continents[index].get("id", "")), guide_node.get_child_count(), regions.size() + 3])
                    integration_ok = false
                    break
                if guide_node.mouse_filter != Control.MOUSE_FILTER_IGNORE:
                    push_error("Region guide container must ignore pointer input")
                    integration_ok = false
                    break

                var brief_panel := guide_node.get_child(2) as Control
                var brief_toggle := _find_named_control(brief_panel, "BriefToggle") as Button
                var brief_body := _find_named_control(brief_panel, "BriefBody") as VBoxContainer
                var continent: Dictionary = continents[index]
                if brief_toggle == null or brief_body == null:
                    push_error("Continent %s is missing the brief toggle or body" % str(continent.get("id", "")))
                    integration_ok = false
                    break
                if brief_toggle.mouse_filter != Control.MOUSE_FILTER_PASS or brief_toggle.custom_minimum_size.y < 40.0:
                    push_error("Continent %s brief toggle must be pass-through with a 40px+ touch target" % str(continent.get("id", "")))
                    integration_ok = false
                    break
                if brief_body.visible or brief_body.mouse_filter != Control.MOUSE_FILTER_IGNORE:
                    push_error("Continent %s brief body must start collapsed and ignore pointer input" % str(continent.get("id", "")))
                    integration_ok = false
                    break
                if not _brief_value_matches(brief_body, "Climate", str(continent.get("climate", ""))):
                    push_error("Continent %s climate text differs from source data" % str(continent.get("id", "")))
                    integration_ok = false
                    break
                if not _brief_value_matches(brief_body, "RulingPower", str(continent.get("ruling_power", ""))):
                    push_error("Continent %s ruling-power text differs from source data" % str(continent.get("id", "")))
                    integration_ok = false
                    break
                if not _brief_value_matches(brief_body, "Conflict", str(continent.get("conflict", ""))):
                    push_error("Continent %s conflict text differs from source data" % str(continent.get("id", "")))
                    integration_ok = false
                    break
                if not _brief_value_matches(brief_body, "CampaignHook", str(continent.get("campaign_hook", ""))):
                    push_error("Continent %s campaign-thread text differs from source data" % str(continent.get("id", "")))
                    integration_ok = false
                    break

                guide_node.call("_on_brief_toggle_pressed")
                if not brief_body.visible or not brief_toggle.text.contains("HIDE"):
                    push_error("Continent %s brief did not open from its toggle handler" % str(continent.get("id", "")))
                    integration_ok = false
                    break
                guide_node.call("_on_brief_toggle_pressed")
                if brief_body.visible or not brief_toggle.text.contains("SHOW"):
                    push_error("Continent %s brief did not collapse from its toggle handler" % str(continent.get("id", "")))
                    integration_ok = false
                    break

                if not regions.is_empty():
                    var first_card := guide_node.get_child(3) as Control
                    if first_card == null or first_card.mouse_filter != Control.MOUSE_FILTER_IGNORE:
                        push_error("Continent %s first region card must ignore pointer input" % str(continent.get("id", "")))
                        integration_ok = false
                        break
        atlas_root.free()
    if not integration_ok:
        failures += 1
        push_error("GlobalAtlas did not build readable region cards and a working input-safe continent brief for all seven continents")
    else:
        print("  ok    seven mobile dossiers build readable cards and a 42px, collapsible authored brief")


func _brief_value_matches(body: Control, node_name: String, expected: String) -> bool:
    var entry := body.get_node_or_null(node_name) as Control
    if entry == null:
        return false
    var value := entry.get_node_or_null("Value") as Label
    return value != null and value.text == expected


func _find_named_control(parent: Node, target_name: String) -> Control:
    for child in parent.get_children():
        if child.name == target_name and child is Control:
            return child as Control
        var nested := _find_named_control(child, target_name)
        if nested != null:
            return nested
    return null
