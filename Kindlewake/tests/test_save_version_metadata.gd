extends SceneTree

const SaveSystemScript = preload("res://scripts/core/save_system.gd")

var ss
var checks: int = 0
var failures: int = 0


func _initialize() -> void:
    ss = SaveSystemScript.new()
    var isolated_test_dir := "user://kindlewake_save_version_%d/" % OS.get_process_id()
    if not ss.set_test_save_directory(isolated_test_dir):
        push_error("Could not isolate save-version tests from player save data.")
        quit(1)
        return

    _test_version_metadata()
    _test_backup_recovery()
    ss.free()
    print("Save version metadata checks: %d   Failures: %d" % [checks, failures])
    quit(1 if failures > 0 else 0)


func check(condition: bool, label: String) -> void:
    checks += 1
    if condition:
        print("  ok    " + label)
    else:
        failures += 1
        print("  FAIL  " + label)


func _envelope(version_value: Variant) -> Dictionary:
    var payload_text := "{}"
    return {
        "meta": {"save_version": version_value},
        "payload": payload_text,
        "checksum": ss.checksum_of(payload_text)
    }


func _expect_version(version_value: Variant, expected_ok: bool, expected_error: String, label: String) -> void:
    var result: Dictionary = ss._decode_envelope(_envelope(version_value))
    check(bool(result.get("ok", false)) == expected_ok, label)
    if not expected_error.is_empty():
        check(str(result.get("error", "")) == expected_error, label + " keeps the correct error classification")


func _test_version_metadata() -> void:
    print("[save version metadata]")
    _expect_version(4, true, "", "integer current save version remains valid")
    _expect_version(4.0, true, "", "integer-valued current save version remains backward-compatible")
    _expect_version(1, true, "", "legacy integer save version still migrates")
    _expect_version(1.0, true, "", "legacy integer-valued float save version still migrates")
    _expect_version(4.5, false, "Save version metadata is invalid.", "fractional current-version metadata is rejected")
    _expect_version(1.5, false, "Save version metadata is invalid.", "fractional legacy-version metadata is rejected")
    _expect_version(4.0000001, false, "Save version metadata is invalid.", "near-integer fractional metadata is rejected")
    _expect_version(0.5, false, "Save version metadata is invalid.", "fractional sub-one metadata is rejected")
    _expect_version(0, false, "Save version metadata is invalid.", "zero save version is rejected")
    _expect_version(-1, false, "Save version metadata is invalid.", "negative save version is rejected")
    _expect_version(NAN, false, "Save version metadata is invalid.", "NaN save version is rejected before integer conversion")
    _expect_version(INF, false, "Save version metadata is invalid.", "positive infinity is rejected before integer conversion")
    _expect_version(-INF, false, "Save version metadata is invalid.", "negative infinity is rejected before integer conversion")
    _expect_version("4", false, "Save version metadata is invalid.", "string save version is rejected")
    _expect_version(null, false, "Save version metadata is invalid.", "null save version is rejected")
    _expect_version(5, false, "Save was made by a newer version of the game.", "future integer save version is not downgraded")
    _expect_version(5.0, false, "Save was made by a newer version of the game.", "future integer-valued float version is not downgraded")
    _expect_version(1.0e300, false, "Save was made by a newer version of the game.", "very large future version is classified without overflowing an integer cast")

    var missing_version := _envelope(1)
    missing_version["meta"] = {}
    var missing_result: Dictionary = ss._decode_envelope(missing_version)
    check(bool(missing_result.get("ok", false)), "legacy envelopes without save_version retain the v1 default")


func _write_primary(slot_id: String, version_value: Variant, payload: Dictionary) -> bool:
    var payload_text: String = JSON.stringify(payload)
    var envelope := {
        "meta": {
            "save_version": version_value,
            "game_version": "0.12.0",
            "unix": Time.get_unix_time_from_system(),
            "summary": "metadata regression fixture"
        },
        "payload": payload_text,
        "checksum": ss.checksum_of(payload_text)
    }
    var file := FileAccess.open(ss.slot_path(slot_id), FileAccess.WRITE)
    if file == null:
        return false
    file.store_string(JSON.stringify(envelope))
    file.close()
    return true


func _test_backup_recovery() -> void:
    print("[save version backup recovery]")
    var slot := "fractional_version"
    ss.delete_slot(slot)
    check(ss.save_slot(slot, {"marker": "backup"}, "valid backup fixture"), "valid backup fixture is written")
    check(ss.save_slot(slot, {"marker": "current"}, "valid primary fixture"), "second valid save preserves the backup")
    check(_write_primary(slot, 4.5, {"marker": "fractional"}), "checksum-valid fractional primary fixture is written")
    var recovered: Dictionary = ss.load_slot(slot)
    check(bool(recovered.get("ok", false)) and bool(recovered.get("from_backup", false))
        and str(recovered.get("payload", {}).get("marker", "")) == "backup",
        "fractional-version primary is rejected and the previous valid backup is restored")
    ss.delete_slot(slot)

    var future_slot := "future_float_version"
    ss.delete_slot(future_slot)
    check(ss.save_slot(future_slot, {"marker": "backup"}, "valid future backup fixture"), "future-version backup fixture is written")
    check(ss.save_slot(future_slot, {"marker": "current"}, "valid future primary fixture"), "future-version primary fixture is rotated")
    check(_write_primary(future_slot, 5.0, {"marker": "future"}), "checksum-valid future float primary fixture is written")
    var future_result: Dictionary = ss.load_slot(future_slot)
    check(not bool(future_result.get("ok", false))
        and str(future_result.get("error", "")) == "Save was made by a newer version of the game.",
        "future integer-valued float primary blocks downgrade to an older backup")
    ss.delete_slot(future_slot)
