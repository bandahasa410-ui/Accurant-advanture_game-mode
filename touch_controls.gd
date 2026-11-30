extends CanvasLayer
## Kontrol layar sentuh untuk HP (landscape):
## - sentuh & geser di sisi KIRI layar  -> joystick (dorong sampai tepi = lari)
## - geser di sisi KANAN layar          -> putar kamera
## - tombol SERANG dan LOMPAT di kanan bawah

signal camera_drag(relative: Vector2)

const JOY_RADIUS := 95.0
const KNOB_RADIUS := 42.0
const JOY_ZONE := 0.42       # porsi kiri layar untuk joystick
const RUN_THRESHOLD := 0.92  # dorongan joystick untuk mulai lari

var pad: Control
var joy_index := -1
var joy_origin := Vector2.ZERO
var joy_knob := Vector2.ZERO
var cam_index := -1
var buttons: Array[Dictionary] = []


func _ready() -> void:
	layer = 10
	pad = Control.new()
	pad.name = "TouchPad"
	pad.set_anchors_preset(Control.PRESET_FULL_RECT)
	pad.mouse_filter = Control.MOUSE_FILTER_IGNORE
	pad.draw.connect(_draw_pad)
	pad.resized.connect(pad.queue_redraw)
	add_child(pad)
	buttons = [
		{"label": "SERANG", "action": "attack", "radius": 82.0, "offset": Vector2(-150, -150),
			"index": -1, "color": Color(0.86, 0.24, 0.24)},
		{"label": "LOMPAT", "action": "jump", "radius": 62.0, "offset": Vector2(-330, -92),
			"index": -1, "color": Color(0.27, 0.53, 0.92)},
	]


func _button_center(b: Dictionary) -> Vector2:
	var offset: Vector2 = b["offset"]
	return pad.size + offset


func _input(event: InputEvent) -> void:
	if not visible:
		return
	if event is InputEventScreenTouch:
		var touch := event as InputEventScreenTouch
		if touch.pressed:
			_touch_down(touch.index, touch.position)
		else:
			_touch_up(touch.index)
		pad.queue_redraw()
	elif event is InputEventScreenDrag:
		var drag := event as InputEventScreenDrag
		if drag.index == joy_index:
			joy_knob = drag.position
			_update_joystick()
			pad.queue_redraw()
		elif drag.index == cam_index:
			camera_drag.emit(drag.relative)


func _touch_down(index: int, pos: Vector2) -> void:
	for b in buttons:
		var radius: float = b["radius"]
		if b["index"] == -1 and pos.distance_to(_button_center(b)) <= radius * 1.2:
			b["index"] = index
			Input.action_press(b["action"])
			return
	if pos.x < pad.size.x * JOY_ZONE:
		if joy_index == -1:
			joy_index = index
			joy_origin = pos
			joy_knob = pos
			_update_joystick()
	elif cam_index == -1:
		cam_index = index


func _touch_up(index: int) -> void:
	for b in buttons:
		if b["index"] == index:
			b["index"] = -1
			Input.action_release(b["action"])
	if index == joy_index:
		joy_index = -1
		for action in ["move_left", "move_right", "move_forward", "move_back", "run"]:
			Input.action_release(action)
	if index == cam_index:
		cam_index = -1


func _update_joystick() -> void:
	var v := (joy_knob - joy_origin) / JOY_RADIUS
	if v.length() > 1.0:
		v = v.normalized()
	_set_axis("move_left", "move_right", v.x)
	_set_axis("move_forward", "move_back", v.y)
	if v.length() >= RUN_THRESHOLD:
		Input.action_press("run")
	else:
		Input.action_release("run")


func _set_axis(negative: String, positive: String, value: float) -> void:
	if value < -0.05:
		Input.action_press(negative, -value)
		Input.action_release(positive)
	elif value > 0.05:
		Input.action_press(positive, value)
		Input.action_release(negative)
	else:
		Input.action_release(negative)
		Input.action_release(positive)


func _draw_pad() -> void:
	var font := ThemeDB.fallback_font
	# joystick (muncul di tempat jari menyentuh; saat diam tampil samar di kiri bawah)
	var active := joy_index != -1
	var base := joy_origin if active else Vector2(170.0, pad.size.y - 160.0)
	var knob := base
	if active:
		var off := joy_knob - joy_origin
		if off.length() > JOY_RADIUS:
			off = off.normalized() * JOY_RADIUS
		knob = base + off
	var alpha := 0.6 if active else 0.32
	pad.draw_circle(base, JOY_RADIUS, Color(1, 1, 1, alpha * 0.3))
	pad.draw_arc(base, JOY_RADIUS, 0.0, TAU, 48, Color(1, 1, 1, alpha), 3.0, true)
	pad.draw_circle(knob, KNOB_RADIUS, Color(1, 1, 1, alpha + 0.15))
	# tombol
	for b in buttons:
		var c := _button_center(b)
		var radius: float = b["radius"]
		var col: Color = b["color"]
		col.a = 0.9 if b["index"] != -1 else 0.6
		pad.draw_circle(c, radius, col)
		pad.draw_arc(c, radius, 0.0, TAU, 48, Color(1, 1, 1, 0.85), 3.0, true)
		var label: String = b["label"]
		pad.draw_string(font, c + Vector2(-radius, 8.0), label, HORIZONTAL_ALIGNMENT_CENTER, radius * 2.0, 22, Color.WHITE)
	# petunjuk kamera
	if cam_index == -1:
		pad.draw_string(font, Vector2(pad.size.x * 0.55, pad.size.y * 0.42), "geser di sini untuk kamera",
			HORIZONTAL_ALIGNMENT_CENTER, pad.size.x * 0.4, 18, Color(1, 1, 1, 0.35))
