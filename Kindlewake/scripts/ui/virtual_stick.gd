class_name VirtualStick
extends Control
## Precision touch stick with a restrained brass-and-ink treatment.
## Controller and keyboard input remain independent and fully supported.

signal vector_changed(value: Vector2)

var value: Vector2 = Vector2.ZERO
var pointer_id: int = -1
var mouse_active: bool = false
var radius: float = 58.0
var knob_radius: float = 23.0
var deadzone: float = 0.14


func _ready() -> void:
    custom_minimum_size = Vector2(156, 156)
    mouse_filter = Control.MOUSE_FILTER_STOP
    queue_redraw()


func _notification(what: int) -> void:
    # Android may cancel a touch sequence when the app is backgrounded.
    # Desktop focus changes can interrupt mouse/touch release delivery too.
    if (
        what == NOTIFICATION_APPLICATION_PAUSED
        or what == NOTIFICATION_APPLICATION_RESUMED
        or what == NOTIFICATION_APPLICATION_FOCUS_OUT
        or what == NOTIFICATION_APPLICATION_FOCUS_IN
    ):
        _cancel_active_input()


func _cancel_active_input() -> void:
    var had_active_input := pointer_id != -1 or mouse_active or not value.is_zero_approx()
    pointer_id = -1
    mouse_active = false
    if had_active_input:
        _set_value(Vector2.ZERO)


func _gui_input(event: InputEvent) -> void:
    if event is InputEventScreenTouch:
        var touch := event as InputEventScreenTouch
        if touch.pressed and pointer_id == -1:
            pointer_id = touch.index
            _update_value(touch.position)
        elif not touch.pressed and touch.index == pointer_id:
            pointer_id = -1
            _set_value(Vector2.ZERO)
    elif event is InputEventScreenDrag:
        var drag := event as InputEventScreenDrag
        if drag.index == pointer_id:
            _update_value(drag.position)
    elif event is InputEventMouseButton and (event as InputEventMouseButton).button_index == MOUSE_BUTTON_LEFT:
        var mouse_button := event as InputEventMouseButton
        mouse_active = mouse_button.pressed
        if mouse_active:
            _update_value(mouse_button.position)
        else:
            _set_value(Vector2.ZERO)
    elif event is InputEventMouseMotion and mouse_active:
        _update_value((event as InputEventMouseMotion).position)


func _update_value(point: Vector2) -> void:
    if radius <= 0.0:
        _set_value(Vector2.ZERO)
        return
    var offset := point - size * 0.5
    var distance := offset.length()
    var raw_strength := clampf(distance / radius, 0.0, 1.0)
    var safe_deadzone := clampf(deadzone, 0.0, 0.95)
    if distance <= 0.001 or raw_strength <= safe_deadzone:
        _set_value(Vector2.ZERO)
        return
    var remapped_strength := (raw_strength - safe_deadzone) / (1.0 - safe_deadzone)
    _set_value(offset / distance * clampf(remapped_strength, 0.0, 1.0))


func _set_value(next: Vector2) -> void:
    value = next.limit_length(1.0)
    vector_changed.emit(value)
    queue_redraw()


func _draw() -> void:
    var centre := size * 0.5
    var engaged := value.length_squared() > 0.0004
    var rim_alpha := 0.76 if engaged else 0.52

    # Layered, translucent base keeps the control legible over every terrain.
    draw_circle(centre, radius + 11.0, Color(0.012, 0.025, 0.032, 0.58))
    draw_circle(centre, radius + 5.0, Color(0.075, 0.105, 0.115, 0.78))
    draw_arc(centre, radius + 4.0, 0.0, TAU, 64, Color(0.76, 0.65, 0.43, rim_alpha), 2.0, true)
    draw_arc(centre, radius - 9.0, 0.0, TAU, 64, Color(0.48, 0.64, 0.59, 0.34), 1.0, true)

    # Sixteen quiet radial marks make direction and travel range easier to read.
    for tick in range(16):
        var angle := TAU * float(tick) / 16.0
        var inner_radius := radius - 8.0 if tick % 4 == 0 else radius - 3.0
        var outer_radius := radius + 1.0
        var direction := Vector2(cos(angle), sin(angle))
        var tick_color := Color(0.86, 0.77, 0.59, 0.78 if tick % 4 == 0 else 0.30)
        draw_line(centre + direction * inner_radius, centre + direction * outer_radius, tick_color, 1.5 if tick % 4 == 0 else 1.0, true)

    draw_circle(centre, 3.0, Color(0.79, 0.69, 0.49, 0.58))
    if engaged:
        draw_line(centre, centre + value * radius, Color(0.70, 0.81, 0.75, 0.32), 2.0, true)

    # Raised knob: dark contact shadow, muted brass shell and cool inset.
    var knob_centre := centre + value * radius
    draw_circle(knob_centre + Vector2(0.0, 2.0), knob_radius + 4.0, Color(0.008, 0.018, 0.024, 0.52))
    draw_circle(knob_centre, knob_radius, Color(0.70, 0.59, 0.39, 0.97))
    draw_circle(knob_centre, knob_radius - 4.0, Color(0.105, 0.16, 0.18, 0.98))
    draw_arc(knob_centre, knob_radius - 2.0, 0.0, TAU, 40, Color(0.96, 0.88, 0.70, 0.88), 2.0, true)
    draw_arc(knob_centre, knob_radius - 8.0, 0.0, TAU, 40, Color(0.56, 0.69, 0.63, 0.58), 1.0, true)
