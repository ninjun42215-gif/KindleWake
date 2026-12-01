extends SceneTree
## Regression coverage for optional appearance data in persisted character sheets.
## Run with: godot --headless --path . --script res://tests/test_character_sheet_persistence.gd

const CharacterSheetScript = preload("res://scripts/core/character_sheet.gd")
const PartyStateScript = preload("res://scripts/core/party_state.gd")

var checks: int = 0
var failures: int = 0


func _initialize() -> void:
    var expected_appearance := {"portrait_id": "torren", "palette": "dunmarrow"}
    var valid_sheet = CharacterSheetScript.from_dict({
        "character_id": "torren",
        "appearance": expected_appearance
    })
    check(valid_sheet.appearance == expected_appearance,
        "valid saved appearance dictionaries are preserved")

    var array_sheet = CharacterSheetScript.from_dict({
        "character_id": "torren",
        "appearance": ["portrait_id", "torren"]
    })
    check(array_sheet.appearance.is_empty(),
        "malformed Array appearance falls back safely without aborting restoration")

    var string_sheet = CharacterSheetScript.from_dict({
        "character_id": "torren",
        "appearance": "invalid appearance payload"
    })
    check(string_sheet.appearance.is_empty(),
        "malformed String appearance falls back safely")

    var legacy_sheet = CharacterSheetScript.from_dict({"character_id": "legacy"})
    check(legacy_sheet.appearance.is_empty(),
        "legacy saves without appearance retain the existing empty default")

    var restored_party = PartyStateScript.from_dict({
        "roster": ["torren"],
        "sheets": {
            "torren": {
                "character_id": "torren",
                "name": "Torren",
                "class_id": "swordsman",
                "level": 1,
                "appearance": []
            }
        },
        "inventory": {},
        "gold": 0,
        "sigil_inv": []
    })
    var restored_sheet = restored_party.sheet("torren")
    check(restored_sheet != null,
        "party restoration retains the member when optional appearance data is malformed")
    check(restored_sheet != null and restored_sheet.appearance.is_empty(),
        "party restoration sanitizes malformed appearance to the legacy default")
    check(restored_sheet != null and restored_sheet.display_name == "Torren",
        "non-cosmetic character identity remains intact after appearance fallback")

    _test_personality_normalization()

    print("Character sheet persistence checks: %d   Failures: %d" % [checks, failures])
    quit(1 if failures > 0 else 0)


func check(condition: bool, label: String) -> void:
    checks += 1
    if condition:
        print("  ok  " + label)
    else:
        failures += 1
        push_error("FAIL: " + label)



func _test_personality_normalization() -> void:
    print("[personality save normalization]")
    var valid_ambition := {
        "id": "protect_the_company",
        "title": "Protect the Company",
        "description": "Keep the company safe",
        "progress": 2,
        "target": 5,
        "deadline": 0,
        "status": "active",
        "combat_focus": "support"
    }
    var valid_sheet = CharacterSheetScript.from_dict({
        "character_id": "torren",
        "personality": {
            "stress": 42,
            "memories": [{"event_id": "first_memory", "summary": "A remembered event"}],
            "behavior": {"courage": 17, "seen_evidence": ["battle_one", "battle_two"]},
            "ambition": valid_ambition
        }
    })
    check(valid_sheet.stress == 42, "valid saved stress is preserved")
    check(valid_sheet.memories.size() == 1 and str(valid_sheet.memories[0].get("event_id", "")) == "first_memory",
        "valid saved personality memories are preserved")
    check(int(valid_sheet.behavior.get("courage", -1)) == 17
        and valid_sheet.behavior.get("seen_evidence", []) == ["battle_one", "battle_two"],
        "valid behavior counters and evidence IDs are preserved")
    check(valid_sheet.ambition == valid_ambition, "valid saved ambition data is preserved")

    var nan_sheet = CharacterSheetScript.from_dict({
        "character_id": "nan_personality",
        "personality": {"stress": NAN, "memories": [], "behavior": {"courage": NAN}}
    })
    check(nan_sheet.stress == 0 and not nan_sheet.behavior.has("courage"),
        "NaN stress and behavior counters fall back without unsafe integer conversion")

    var positive_infinity_sheet = CharacterSheetScript.from_dict({
        "character_id": "positive_infinity_personality",
        "personality": {"stress": INF, "memories": [], "behavior": {"courage": INF}}
    })
    check(positive_infinity_sheet.stress == 0 and not positive_infinity_sheet.behavior.has("courage"),
        "positive-infinity personality values are rejected safely")

    var negative_infinity_sheet = CharacterSheetScript.from_dict({
        "character_id": "negative_infinity_personality",
        "personality": {"stress": -INF, "memories": [], "behavior": {"courage": -INF}}
    })
    check(negative_infinity_sheet.stress == 0 and not negative_infinity_sheet.behavior.has("courage"),
        "negative-infinity personality values are rejected safely")

    var memory_history: Array = []
    for index in range(45):
        memory_history.append({"event_id": "memory_%d" % index, "index": index})
    var bounded_sheet = CharacterSheetScript.from_dict({
        "character_id": "bounded_personality",
        "personality": {
            "stress": 120,
            "memories": memory_history,
            "behavior": {
                "courage": 17,
                "over_cap": 1500,
                "negative_fraction": -0.5,
                "bad_nan": NAN,
                "bad_infinity": INF,
                "seen_evidence": ["event_a", "event_a", "", 7, "event_b"]
            }
        }
    })
    check(bounded_sheet.stress == 100, "finite stress values retain the existing 0-100 clamp")
    check(bounded_sheet.memories.size() == 40 and int(bounded_sheet.memories[0].get("index", -1)) == 5,
        "personality memory history remains bounded to the latest forty entries")
    check(int(bounded_sheet.behavior.get("courage", -1)) == 17
        and int(bounded_sheet.behavior.get("over_cap", -1)) == 1000,
        "finite behavior counters are preserved and capped at the authored evidence limit")
    check(int(bounded_sheet.behavior.get("negative_fraction", -1)) == 0
        and not bounded_sheet.behavior.has("bad_nan")
        and not bounded_sheet.behavior.has("bad_infinity"),
        "invalid behavior counters are safely normalized without corrupting other evidence")
    check(bounded_sheet.behavior.get("seen_evidence", []) == ["event_a", "event_b"],
        "seen evidence IDs are deduplicated and malformed entries are discarded")

    var malformed_personality_sheet = CharacterSheetScript.from_dict({
        "character_id": "legacy_personality",
        "personality": ["not", "a", "dictionary"]
    })
    check(malformed_personality_sheet.stress == 0
        and malformed_personality_sheet.memories.is_empty()
        and malformed_personality_sheet.behavior.is_empty()
        and malformed_personality_sheet.ambition.is_empty(),
        "malformed top-level personality data falls back to legacy defaults")
