extends Node3D
## Titik awal game: menyiapkan tombol, langit & cahaya, arena, pemain, HUD dan kontrol sentuh.

const PlayerScript := preload("res://scripts/player.gd")
const LevelScript := preload("res://scripts/level.gd")
const HudScript := preload("res://scripts/hud.gd")
const TouchScript := preload("res://scripts/touch_controls.gd")

var player: CharacterBody3D
var hud: CanvasLayer
var total_crystals := 0
var collected := 0
var knockdowns := 0


func _ready() -> void:
	setup_input()
	_make_environment()

	var level := LevelScript.new() as Node3D
	level.name = "Level"
	add_child(level)

	player = PlayerScript.new() as CharacterBody3D
	player.name = "Player"
	player.position = Vector3(0, 0.1, 0)
	add_child(player)

	hud = HudScript.new() as CanvasLayer
	hud.name = "HUD"
	add_child(hud)

	var touch := TouchScript.new() as CanvasLayer
	touch.name = "TouchControls"
	add_child(touch)
	touch.visible = DisplayServer.is_touchscreen_available()
	touch.connect("camera_drag", Callable(player, "on_touch_camera_drag"))

	for c in get_tree().get_nodes_in_group("crystal"):
		total_crystals += 1
		c.connect("collected", _on_crystal_collected)
	for d in get_tree().get_nodes_in_group("hittable"):
		d.connect("knocked_down", _on_dummy_knocked_down)

	hud.call("set_count", 0, total_crystals)
	hud.call("show_message", "Kumpulkan %d kristal & tumbangkan boneka latihan!" % total_crystals, 5.0)


func _on_crystal_collected() -> void:
	collected += 1
	hud.call("set_count", collected, total_crystals)
	if collected >= total_crystals:
		hud.call("show_message", "HEBAT! Semua kristal terkumpul!", 6.0)
	else:
		hud.call("show_message", "Kristal +1", 1.2)


func _on_dummy_knocked_down() -> void:
	knockdowns += 1
	hud.call("show_message", "Boneka tumbang! (%d)" % knockdowns, 1.5)


func _make_environment() -> void:
	var sky_mat := ProceduralSkyMaterial.new()
	sky_mat.sky_top_color = Color(0.33, 0.58, 0.92)
	sky_mat.sky_horizon_color = Color(0.74, 0.85, 0.95)
	sky_mat.ground_bottom_color = Color(0.32, 0.38, 0.28)
	sky_mat.ground_horizon_color = Color(0.74, 0.85, 0.95)
	var sky := Sky.new()
	sky.sky_material = sky_mat

	var env := Environment.new()
	env.background_mode = Environment.BG_SKY
	env.sky = sky
	env.ambient_light_source = Environment.AMBIENT_SOURCE_SKY
	env.ambient_light_energy = 0.9
	env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	env.fog_enabled = true
	env.fog_light_color = Color(0.74, 0.85, 0.95)
	env.fog_density = 0.012
	env.fog_sky_affect = 0.0
	var world_env := WorldEnvironment.new()
	world_env.environment = env
	add_child(world_env)

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-52.0, 205.0, 0.0)
	sun.light_energy = 1.15
	sun.shadow_enabled = true
	sun.directional_shadow_mode = DirectionalLight3D.SHADOW_PARALLEL_2_SPLITS
	sun.directional_shadow_max_distance = 40.0
	add_child(sun)


## Membuat semua tombol kontrol lewat kode, jadi tidak perlu mengatur Input Map.
static func setup_input() -> void:
	var keys := {
		"move_forward": [KEY_W, KEY_UP],
		"move_back": [KEY_S, KEY_DOWN],
		"move_left": [KEY_A, KEY_LEFT],
		"move_right": [KEY_D, KEY_RIGHT],
		"jump": [KEY_SPACE],
		"run": [KEY_SHIFT],
		"attack": [KEY_J, KEY_K],
	}
	for action in keys:
		if InputMap.has_action(action):
			continue
		InputMap.add_action(action, 0.1)
		for k in keys[action]:
			var ev := InputEventKey.new()
			ev.physical_keycode = k
			InputMap.action_add_event(action, ev)
	var click := InputEventMouseButton.new()
	click.button_index = MOUSE_BUTTON_LEFT
	InputMap.action_add_event("attack", click)
