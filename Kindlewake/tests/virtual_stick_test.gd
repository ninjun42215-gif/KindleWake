extends SceneTree
## Focused regression for the world-map virtual stick.
## Run after import: godot --headless --path . --script res://tests/virtual_stick_test.gd

const VirtualStickScript = preload("res://scripts/ui/virtual_stick.gd")

var checks: int = 0
var failures: int = 0


func _initialize() -> void:
    call_deferred("_run")


func _check(condition: bool, label: String) -> void:
    checks += 1
    if condition:
        print("  ok    " + label)
    else:
        failures += 1
        push_error("FAIL: " + label)


func _run() -> void:
    var stick: Control = VirtualStickScript.new()
    root.add_child(stick)
    stick.size = Vector2(156.0, 156.0)
    await process_frame

    _check(stick.custom_minimum_size == Vector2(156.0, 156.0), "existing 156px mobile hit area is preserved")
    _check(stick.mouse_filter == Control.MOUSE_FILTER_STOP, "stick retains exclusive touch hit testing")

    var emitted: Array[Vector2] = []
    stick.vector_changed.connect(func(next_value: Vector2) -> void:
        emitted.append(next_value)
    )

    var centre := Vector2(78.0, 78.0)
    var first_touch := InputEventScreenTouch.new()
    first_touch.index = 3
    first_touch.pressed = true
    first_touch.position = centre
    stick._gui_input(first_touch)
    _check(stick.pointer_id == 3, "first finger owns the stick")

    var second_touch := InputEventScreenTouch.new()
    second_touch.index = 8
    second_touch.pressed = true
    second_touch.position = centre + Vector2(0.0, -40.0)
    stick._gui_input(second_touch)
    _check(stick.pointer_id == 3, "second finger cannot steal an active stick")

    var foreign_drag := InputEventScreenDrag.new()
    foreign_drag.index = 8
    foreign_drag.position = centre + Vector2(0.0, -58.0)
    stick._gui_input(foreign_drag)
    _check(stick.value.is_zero_approx(), "foreign finger cannot change movement")

    var drag := InputEventScreenDrag.new()
    drag.index = 3
    drag.position = centre + Vector2(58.0, 0.0)
    stick._gui_input(drag)
    _check(stick.value.x > 0.98 and absf(stick.value.y) < 0.001, "full right deflection reaches full positive X")

    var foreign_release := InputEventScreenTouch.new()
    foreign_release.index = 8
    foreign_release.pressed = false
    foreign_release.position = centre
    stick._gui_input(foreign_release)
    _check(stick.pointer_id == 3 and stick.value.x > 0.98, "foreign finger release does not cancel movement")

    var release := InputEventScreenTouch.new()
    release.index = 3
    release.pressed = false
    release.position = centre
    stick._gui_input(release)
    _check(stick.pointer_id == -1 and stick.value.is_zero_approx(), "owning finger release resets movement")

    var second_press := InputEventScreenTouch.new()
    second_press.index = 5
    second_press.pressed = true
    second_press.position = centre
    stick._gui_input(second_press)

    var deadzone_drag := InputEventScreenDrag.new()
    deadzone_drag.index = 5
    deadzone_drag.position = centre + Vector2(5.0, 0.0)
    stick._gui_input(deadzone_drag)
    _check(stick.value.is_zero_approx(), "small accidental movement remains inside the deadzone")

    deadzone_drag.position = centre + Vector2(29.0, 0.0)
    stick._gui_input(deadzone_drag)
    _check(stick.value.x > 0.35 and stick.value.x < 0.50, "half travel remaps smoothly beyond the deadzone")

    deadzone_drag.position = centre + Vector2(116.0, 0.0)
    stick._gui_input(deadzone_drag)
    _check(stick.value.x > 0.98 and stick.value.x <= 1.0, "travel clamps at the configured radius")

    var final_release := InputEventScreenTouch.new()
    final_release.index = 5
    final_release.pressed = false
    final_release.position = centre
    stick._gui_input(final_release)

    var mouse_down := InputEventMouseButton.new()
    mouse_down.button_index = MOUSE_BUTTON_LEFT
    mouse_down.pressed = true
    mouse_down.position = centre
    stick._gui_input(mouse_down)
    var mouse_motion := InputEventMouseMotion.new()
    mouse_motion.position = centre + Vector2(0.0, -58.0)
    stick._gui_input(mouse_motion)
    _check(stick.mouse_active and stick.value.y < -0.98, "mouse drag remains available for editor and desktop QA")

    var mouse_up := InputEventMouseButton.new()
    mouse_up.button_index = MOUSE_BUTTON_LEFT
    mouse_up.pressed = false
    mouse_up.position = centre
    stick._gui_input(mouse_up)
    _check(not stick.mouse_active and stick.value.is_zero_approx(), "mouse release resets movement")

    # Android may not deliver the owning finger's release after backgrounding.
    var paused_touch := InputEventScreenTouch.new()
    paused_touch.index = 12
    paused_touch.pressed = true
    paused_touch.position = centre
    stick._gui_input(paused_touch)
    var paused_drag := InputEventScreenDrag.new()
    paused_drag.index = 12
    paused_drag.position = centre + Vector2(58.0, 0.0)
    stick._gui_input(paused_drag)
    _check(stick.pointer_id == 12 and stick.value.x > 0.98, "touch is active before Android pause")
    stick._notification(Node.NOTIFICATION_APPLICATION_PAUSED)
    _check(stick.pointer_id == -1 and stick.value.is_zero_approx(), "Android pause releases touch ownership and movement")
    stick._gui_input(paused_drag)
    _check(stick.pointer_id == -1 and stick.value.is_zero_approx(), "late drag after pause cannot restart movement")

    # Desktop focus loss can also interrupt a touch release.
    var focus_touch := InputEventScreenTouch.new()
    focus_touch.index = 14
    focus_touch.pressed = true
    focus_touch.position = centre
    stick._gui_input(focus_touch)
    var focus_drag := InputEventScreenDrag.new()
    focus_drag.index = 14
    focus_drag.position = centre + Vector2(-58.0, 0.0)
    stick._gui_input(focus_drag)
    _check(stick.pointer_id == 14 and stick.value.x < -0.98, "touch is active before desktop focus loss")
    stick._notification(Node.NOTIFICATION_APPLICATION_FOCUS_OUT)
    _check(stick.pointer_id == -1 and stick.value.is_zero_approx(), "desktop focus loss releases touch ownership")

    # A mouse press interrupted by focus loss must not remain latched.
    mouse_down.position = centre
    stick._gui_input(mouse_down)
    mouse_motion.position = centre + Vector2(0.0, -58.0)
    stick._gui_input(mouse_motion)
    _check(stick.mouse_active and stick.value.y < -0.98, "mouse is active before focus loss")
    stick._notification(Node.NOTIFICATION_APPLICATION_FOCUS_OUT)
    _check(not stick.mouse_active and stick.value.is_zero_approx(), "focus loss releases mouse ownership")

    # Resume/focus-in are defensive reset points if an OS pause/focus-out was missed.
    stick._gui_input(mouse_down)
    stick._gui_input(mouse_motion)
    stick._notification(Node.NOTIFICATION_APPLICATION_RESUMED)
    _check(not stick.mouse_active and stick.value.is_zero_approx(), "Android resume clears stale mouse input")
    stick._gui_input(mouse_down)
    stick._gui_input(mouse_motion)
    stick._notification(Node.NOTIFICATION_APPLICATION_FOCUS_IN)
    _check(not stick.mouse_active and stick.value.is_zero_approx(), "desktop focus-in clears stale mouse input")

    var event_count_before_idle_notifications := emitted.size()
    stick._notification(Node.NOTIFICATION_APPLICATION_PAUSED)
    stick._notification(Node.NOTIFICATION_APPLICATION_RESUMED)
    stick._notification(Node.NOTIFICATION_APPLICATION_FOCUS_OUT)
    stick._notification(Node.NOTIFICATION_APPLICATION_FOCUS_IN)
    _check(emitted.size() == event_count_before_idle_notifications, "idle lifecycle notifications do not emit duplicate movement resets")

    _check(emitted.size() >= 18, "movement changes continue to emit the existing vector_changed signal")

    stick.queue_free()
    await process_frame
    print("Virtual stick checks: %d   Failures: %d" % [checks, failures])
    quit(1 if failures > 0 else 0)
