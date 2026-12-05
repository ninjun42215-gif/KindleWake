extends SceneTree
## Focused regression for the Vessmoor, Tarnholt and Sallow Keep interior dressing.
## Run: godot --headless --path Kindlewake --script res://tests/regional_interior_content_test.gd

const LocalMapScript = preload("res://scripts/world/local_map.gd")
const FURNITURE := "BSKXHUPNC"
const TARGETS := [
    "cindermead_inn", "cindermead_market", "cindermead_recruit",
    "redwater_inn", "redwater_market", "redwater_recruit",
    "milefort_inn", "milefort_market", "milefort_recruit",
    "tarnholt_inn", "sallow_keep_hall", "sallow_keep_barracks",
    "elderbough_watch_hall", "quillon_archive", "redwater_storehouse"
]

var checks := 0
var failures := 0


func _initialize() -> void:
    var source := FileAccess.get_file_as_string("res://data/locations.json")
    check(not source.is_empty(), "location catalogue loads")
    if source.is_empty():
        quit(1)
        return

    var parsed: Variant = JSON.parse_string(source)
    check(parsed is Dictionary, "location catalogue parses as a dictionary")
    if not parsed is Dictionary:
        quit(1)
        return

    var definitions: Dictionary = parsed.get("maps", {})
    var maps: Dictionary = LocalMapScript.load_all(definitions)
    var errors: Array[String] = LocalMapScript.validate(maps)
    check(errors.is_empty(), "all town, dungeon and interior maps preserve LocalMap connectivity")
    for error in errors:
        push_error(error)

    for map_id in TARGETS:
        check(definitions.has(map_id), "dressed interior exists: " + map_id)
        if not definitions.has(map_id):
            continue
        var definition: Dictionary = definitions[map_id]
        var rows: Array = definition.get("rows", [])
        var furniture_count := 0
        var timber_count := 0
        for row_value in rows:
            var row := str(row_value)
            for x in range(row.length()):
                var glyph := row.substr(x, 1)
                if FURNITURE.contains(glyph):
                    furniture_count += 1
                if glyph == "=":
                    timber_count += 1
        check(furniture_count >= 4, map_id + " has a readable room-purpose furniture layout")
        check(timber_count >= 30, map_id + " uses the existing timber-floor treatment")
        check(not definition.get("spots", []).is_empty(), map_id + " retains authored NPC/service/story spots")
        check(not definition.get("doors", {}).is_empty(), map_id + " retains its authored exit door")

    _check_room_identity(definitions, "cindermead_inn", "BHX", "inn")
    _check_room_identity(definitions, "redwater_market", "KSU", "market")
    _check_room_identity(definitions, "milefort_recruit", "NPX", "muster hall")
    _check_room_identity(definitions, "sallow_keep_hall", "PNX", "keep hall")
    _check_room_identity(definitions, "sallow_keep_barracks", "BC", "barracks")
    _check_room_identity(definitions, "elderbough_watch_hall", "NS", "watch hall")
    _check_room_identity(definitions, "quillon_archive", "SXP", "archive")
    _check_room_identity(definitions, "redwater_storehouse", "SUC", "seed store")

    print("\nRegional interior checks: %d   Failures: %d" % [checks, failures])
    quit(1 if failures > 0 else 0)


func _check_room_identity(definitions: Dictionary, map_id: String, required: String, label: String) -> void:
    var rows: Array = definitions.get(map_id, {}).get("rows", [])
    var joined := ""
    for row_value in rows:
        joined += str(row_value)
    for index in range(required.length()):
        var glyph := required.substr(index, 1)
        check(joined.contains(glyph), label + " contains its authored " + glyph + " detail")


func check(condition: bool, label: String) -> void:
    checks += 1
    if condition:
        print("  ok    " + label)
    else:
        failures += 1
        push_error("FAIL: " + label)
