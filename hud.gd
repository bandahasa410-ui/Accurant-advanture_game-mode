extends CanvasLayer
## Tampilan di layar: penghitung kristal dan pesan singkat.

var counter: Label
var message: Label
var _msg_tween: Tween


func _ready() -> void:
	layer = 5
	counter = _make_label(30)
	counter.position = Vector2(28, 18)
	message = _make_label(32)
	message.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	message.anchor_left = 0.0
	message.anchor_right = 1.0
	message.offset_left = 0.0
	message.offset_right = 0.0
	message.offset_top = 80.0
	message.offset_bottom = 130.0
	message.modulate.a = 0.0


func _make_label(font_size: int) -> Label:
	var l := Label.new()
	l.add_theme_font_size_override("font_size", font_size)
	l.add_theme_color_override("font_color", Color.WHITE)
	l.add_theme_color_override("font_outline_color", Color(0.1, 0.08, 0.12))
	l.add_theme_constant_override("outline_size", 8)
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(l)
	return l


func set_count(value: int, total: int) -> void:
	counter.text = "Kristal: %d / %d" % [value, total]


func show_message(text: String, seconds := 3.0) -> void:
	message.text = text
	message.modulate.a = 1.0
	if _msg_tween:
		_msg_tween.kill()
	_msg_tween = create_tween()
	_msg_tween.tween_interval(seconds)
	_msg_tween.tween_property(message, "modulate:a", 0.0, 0.8)
