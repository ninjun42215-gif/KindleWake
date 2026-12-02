extends SceneTree

const RuneSystemScript = preload("res://scripts/core/rune_system.gd")
const CharacterSheetScript = preload("res://scripts/core/character_sheet.gd")
const PartyStateScript = preload("res://scripts/core/party_state.gd")
const ItemInfoScript = preload("res://scripts/core/item_info.gd")

var checks: int = 0
var failures: int = 0


func _initialize() -> void:
    _test_safe_ap_and_instances()
    _test_character_and_party_restore()
    _test_rune_runtime_and_fusion()
    print("\nRune AP integrity: %d checks, %d failures" % [checks, failures])
    quit(1 if failures > 0 else 0)


func _check(condition: bool, label: String) -> void:
    checks += 1
    if condition:
        print("PASS: " + label)
    else:
        failures += 1
        push_error("FAIL: " + label)


func _test_safe_ap_and_instances() -> void:
    _check(RuneSystemScript.safe_ap(35) == 35, "integer AP remains unchanged")
    _check(RuneSystemScript.safe_ap(35.9) == 35, "finite fractional AP keeps legacy truncation")
    _check(RuneSystemScript.safe_ap(-12) == 0, "negative AP is clamped to zero")
    _check(RuneSystemScript.safe_ap("60") == 0, "string AP is rejected without conversion")
    _check(RuneSystemScript.safe_ap(NAN) == 0, "NaN AP is rejected before integer conversion")
    _check(RuneSystemScript.safe_ap(INF) == 0, "positive infinity AP is rejected")
    _check(RuneSystemScript.safe_ap(-INF) == 0, "negative infinity AP is rejected")
    _check(RuneSystemScript.safe_ap(1.0e30) == RuneSystemScript.MAX_INSTANCE_AP, "oversized finite AP is bounded")
    _check(RuneSystemScript.safe_ap(2147483648) == RuneSystemScript.MAX_INSTANCE_AP, "oversized integer AP is bounded")
    var normalized: Dictionary = RuneSystemScript.normalize_instance({"id":"ember","ap":INF,"spawned":true,"future_tag":"kept"})
    _check(int(normalized.get("ap", -1)) == 0 and bool(normalized.get("spawned", false)), "instance normalization repairs AP and preserves known metadata")
    _check(str(normalized.get("future_tag", "")) == "kept", "unknown rune-instance metadata is preserved")
    var legacy: Dictionary = RuneSystemScript.normalize_instance("ember")
    _check(str(legacy.get("id", "")) == "ember" and int(legacy.get("ap", -1)) == 0, "legacy string rune entries remain supported")
    _check(RuneSystemScript.normalize_instance("").is_empty(), "empty legacy rune entries remain empty")


func _test_character_and_party_restore() -> void:
    var sheet_payload := {
        "character_id":"test_companion",
        "name":"Test Companion",
        "personality":{},
        "sigils":{
            "weapon":[
                {"id":"ember","ap":INF},
                {"id":"ember","ap":60.9},
                "ember",
                ""
            ],
            "armor":[]
        }
    }
    var restored_sheet = CharacterSheetScript.from_dict(sheet_payload)
    var weapon_runes: Array = restored_sheet.sigils["weapon"]
    _check(int(weapon_runes[0].get("ap", -1)) == 0, "character restore normalizes non-finite socketed rune AP")
    _check(int(weapon_runes[1].get("ap", -1)) == 60, "character restore preserves finite legacy AP by truncation")
    _check(str(weapon_runes[2].get("id", "")) == "ember" and int(weapon_runes[2].get("ap", -1)) == 0, "character restore retains legacy string socket entries")
    _check(weapon_runes[3].is_empty(), "empty socket entries remain empty after restore")

    var party_payload := {
        "roster":["test_companion"],
        "sheets":{"test_companion":sheet_payload},
        "inventory":{},
        "gold":0,
        "sigil_inv":[
            {"id":"ember","ap":INF,"spawned":true},
            "ember",
            ""
        ]
    }
    var restored_party = PartyStateScript.from_dict(party_payload)
    _check(restored_party.sigil_inv.size() == 2, "party restore preserves rune inventory entries and ignores empty legacy strings")
    _check(int(restored_party.sigil_inv[0].get("ap", -1)) == 0 and bool(restored_party.sigil_inv[0].get("spawned", false)), "party restore normalizes AP while preserving instance metadata")
    _check(str(restored_party.sigil_inv[1].get("id", "")) == "ember", "party restore retains legacy string inventory entries")
    var round_trip = PartyStateScript.from_dict(restored_party.to_dict())
    _check(int(round_trip.sigil_inv[0].get("ap", -1)) == 0, "normalized rune inventory survives a second serialization restore")
    _check(int(round_trip.sheet("test_companion").sigils["weapon"][1].get("ap", -1)) == 60, "normalized socketed rune AP survives a second serialization restore")


func _test_rune_runtime_and_fusion() -> void:
    var defs := {"ember":{"grade":"common","ap":[60,220,520],"fusion_allowed":true}}
    _check(RuneSystemScript.rune_level({"id":"ember","ap":INF}, defs) == 1, "fusion mastery treats non-finite AP as level one")
    _check(RuneSystemScript.rune_level({"id":"ember","ap":60.9}, defs) == 2, "fusion mastery preserves finite fractional AP behavior")
    var inventory: Array = [
        {"id":"ember","ap":INF},
        "legacy-entry",
        7,
        {"id":"ember","ap":60.9},
        {"id":"ember","ap":220}
    ]
    var matches: Array[int] = RuneSystemScript.matching_indices(inventory, "ember", "any", defs)
    _check(matches == [0, 3, 4], "fusion matching skips malformed non-dictionary inventory entries")
    var preview: Dictionary = RuneSystemScript.preview(inventory, "ember", defs)
    _check(bool(preview.get("ok", false)) and int(preview.get("chance", 0)) == 78, "fusion preview uses safely normalized AP mastery")
    var rng := RandomNumberGenerator.new()
    rng.seed = 20261202
    var result: Dictionary = RuneSystemScript.combine(inventory, "ember", "any", defs, rng)
    _check(bool(result.get("ok", false)) and inventory.size() == 3, "fusion consumes only the three matching rune instances")
    _check(inventory[0] == "legacy-entry" and inventory[1] == 7, "fusion preserves unrelated legacy/malformed inventory entries")
    _check(typeof(inventory[2]) == TYPE_DICTIONARY and str(inventory[2].get("id", "")) == "ember", "fusion returns one valid rune instance")
    var mend := {"ap":[60,220,520]}
    _check(CharacterSheetScript.sigil_level({"id":"mend","ap":INF}, mend) == 1, "socketed rune level calculation safely handles infinity")
    _check(CharacterSheetScript.sigil_ap_to_next({"id":"mend","ap":INF}, mend) == 60, "socketed rune progress safely handles infinity")
    _check(ItemInfoScript.sigil_progress({"id":"mend","ap":INF}, mend) == "Lv 1/4, 60 AP to next", "rune progress UI safely handles malformed AP")
    _check(ItemInfoScript.sigil_ap_text({"id":"mend","ap":INF}, mend) == "0/60 AP", "rune socket AP label safely handles malformed AP")
    var ap_sheet = CharacterSheetScript.new()
    ap_sheet.equipment["weapon"] = "test_weapon"
    ap_sheet.sigils["weapon"] = [{"id":"mend","ap":INF}]
    var ap_items := {"test_weapon":{"sockets":1,"ap_mult":1}}
    var ap_defs := {"mend":{"ap":[60,220,520],"levels":[{},{},{},{}]}}
    var ap_report: Array = ap_sheet.award_ap(10, ap_items, ap_defs)
    _check(ap_report.size() == 1 and int(ap_sheet.sigils["weapon"][0].get("ap", -1)) == 10, "battle AP awards safely repair non-finite socket AP before progress")
