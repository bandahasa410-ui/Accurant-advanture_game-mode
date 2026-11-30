extends CharacterBody3D
## Karakter utama: gerak, kamera orang ketiga, lompat dan serang.
## Bisa dikendalikan dengan layar sentuh (HP) maupun keyboard + mouse (PC).

signal attack_landed(count: int)

const HERO_SCENE := preload("res://assets/characters/hero_rigged.glb")

@export var walk_speed := 2.4
@export var run_speed := 4.6
@export var jump_velocity := 5.6
@export var turn_speed := 12.0
@export var acceleration := 10.0
@export var mouse_sensitivity := 0.003
@export var touch_sensitivity := 0.006

const WALK_ANIM_SPEED := 1.5   # m/s yang cocok dengan animasi Walk pada kecepatan 1x
const RUN_ANIM_SPEED := 3.2    # m/s yang cocok dengan animasi Run pada kecepatan 1x
const ATTACK_SPEED := 1.3      # animasi serang diputar sedikit lebih cepat
const ATTACK_HIT_TIME := 0.42  # detik (dalam waktu animasi) saat pedang mengenai sasaran
const ATTACK_RANGE := 2.0
const AUTO_AIM_RANGE := 3.2

var model: Node3D
var pivot: Node3D
var spring_arm: SpringArm3D
var camera: Camera3D
var anim: AnimationPlayer
var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")
var use_touch := false
var attacking := false
var attack_time := 0.0
var hit_done := false
var shake := 0.0
var spawn_point := Vector3.ZERO


func _ready() -> void:
	spawn_point = global_position
	add_to_group("player")
	use_touch = DisplayServer.is_touchscreen_available()
	_build()
	if not use_touch:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _build() -> void:
	var shape := CapsuleShape3D.new()
	shape.radius = 0.3
	shape.height = 1.7
	var col := CollisionShape3D.new()
	col.shape = shape
	col.position.y = 0.85
	add_child(col)

	model = HERO_SCENE.instantiate() as Node3D
	model.name = "Model"
	add_child(model)
	_apply_toon_look(model)

	pivot = Node3D.new()
	pivot.name = "CameraPivot"
	pivot.position.y = 1.4
	pivot.rotation.y = PI   # kamera mulai di belakang karakter
	add_child(pivot)
	spring_arm = SpringArm3D.new()
	spring_arm.spring_length = 4.2
	spring_arm.margin = 0.2
	spring_arm.rotation.x = deg_to_rad(-18.0)
	spring_arm.add_excluded_object(get_rid())
	pivot.add_child(spring_arm)
	camera = Camera3D.new()
	camera.fov = 70.0
	camera.current = true
	spring_arm.add_child(camera)

	anim = model.find_child("AnimationPlayer", true, false) as AnimationPlayer
	if anim == null:
		push_error("AnimationPlayer tidak ditemukan di dalam model karakter.")
		return
	for anim_name in ["Idle", "Walk", "Run", "Jump"]:
		if anim.has_animation(anim_name):
			anim.get_animation(anim_name).loop_mode = Animation.LOOP_LINEAR
	anim.animation_finished.connect(_on_animation_finished)
	anim.play("Idle")


## Gaya anime: bayangan dua tingkat (toon) + garis tepi gelap.
func _apply_toon_look(root: Node) -> void:
	var outline := StandardMaterial3D.new()
	outline.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	outline.albedo_color = Color(0.11, 0.08, 0.08)
	outline.cull_mode = BaseMaterial3D.CULL_FRONT
	outline.grow = true
	outline.grow_amount = 0.007
	for node in root.find_children("*", "MeshInstance3D", true, false):
		var mesh_inst := node as MeshInstance3D
		if mesh_inst == null or mesh_inst.mesh == null:
			continue
		for i in mesh_inst.mesh.get_surface_count():
			var src := mesh_inst.get_active_material(i) as BaseMaterial3D
			if src == null:
				continue
			var mat := src.duplicate() as BaseMaterial3D
			mat.diffuse_mode = BaseMaterial3D.DIFFUSE_TOON
			mat.specular_mode = BaseMaterial3D.SPECULAR_TOON
			mat.next_pass = outline
			mesh_inst.set_surface_override_material(i, mat)


func _unhandled_input(event: InputEvent) -> void:
	if use_touch:
		return
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotate_camera((event as InputEventMouseMotion).relative * mouse_sensitivity)
	elif event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	elif event is InputEventMouseButton and event.is_pressed() and Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func rotate_camera(amount: Vector2) -> void:
	pivot.rotation.y -= amount.x
	spring_arm.rotation.x = clampf(spring_arm.rotation.x - amount.y, deg_to_rad(-65.0), deg_to_rad(20.0))


## Dipanggil oleh kontrol sentuh saat jari menggeser layar bagian kanan.
func on_touch_camera_drag(relative: Vector2) -> void:
	rotate_camera(relative * touch_sensitivity)


func _physics_process(delta: float) -> void:
	# gravitasi & lompat
	if not is_on_floor():
		velocity.y -= gravity * delta
	elif Input.is_action_just_pressed("jump") and not attacking:
		velocity.y = jump_velocity

	# serang
	if Input.is_action_just_pressed("attack") and not attacking and is_on_floor():
		_start_attack()
	if attacking:
		attack_time += delta * ATTACK_SPEED
		if not hit_done and attack_time >= ATTACK_HIT_TIME:
			hit_done = true
			_do_hit()
		if attack_time > 1.3:   # pengaman bila sinyal animasi tidak datang
			attacking = false

	# gerak relatif terhadap arah kamera
	var input := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var dir := Vector3(input.x, 0.0, input.y).rotated(Vector3.UP, pivot.rotation.y)
	var speed := run_speed if Input.is_action_pressed("run") else walk_speed
	if attacking:
		speed *= 0.15
	var target := dir * speed
	var t := 1.0 - exp(-acceleration * delta)
	velocity.x = lerpf(velocity.x, target.x, t)
	velocity.z = lerpf(velocity.z, target.z, t)

	# hadapkan badan ke arah gerak (model glTF menghadap +Z)
	if dir.length() > 0.1 and not attacking:
		model.rotation.y = lerp_angle(model.rotation.y, atan2(dir.x, dir.z), 1.0 - exp(-turn_speed * delta))

	move_and_slide()

	if global_position.y < -12.0:
		respawn()
	_update_animation()
	_update_shake(delta)


func _start_attack() -> void:
	attacking = true
	attack_time = 0.0
	hit_done = false
	var target := _nearest_target(AUTO_AIM_RANGE)
	if target:
		var to := target.global_position - global_position
		model.rotation.y = atan2(to.x, to.z)
	if anim:
		anim.speed_scale = 1.0
		anim.play("Attack", 0.08, ATTACK_SPEED)
	else:
		attacking = false


func _nearest_target(max_range: float) -> Node3D:
	var best: Node3D = null
	var best_d := max_range
	for node in get_tree().get_nodes_in_group("hittable"):
		var n := node as Node3D
		if n == null:
			continue
		var d := n.global_position.distance_to(global_position)
		if d < best_d:
			best_d = d
			best = n
	return best


func _do_hit() -> void:
	var facing := Vector3(sin(model.rotation.y), 0.0, cos(model.rotation.y))
	var hits := 0
	for node in get_tree().get_nodes_in_group("hittable"):
		var target := node as Node3D
		if target == null or not target.has_method("hit"):
			continue
		var to := target.global_position - global_position
		to.y = 0.0
		var dist := to.length()
		if dist <= ATTACK_RANGE and (dist < 0.5 or facing.dot(to / dist) > 0.25):
			target.call("hit", facing)
			hits += 1
	if hits > 0:
		shake = 0.2
		attack_landed.emit(hits)
		_hit_stop()


## Jeda sepersekian detik saat pedang kena: membuat pukulan terasa "berat".
func _hit_stop() -> void:
	Engine.time_scale = 0.05
	await get_tree().create_timer(0.07, true, false, true).timeout
	Engine.time_scale = 1.0


func _update_animation() -> void:
	if anim == null or attacking:
		return
	var hspeed := Vector2(velocity.x, velocity.z).length()
	if not is_on_floor():
		_play("Jump", 0.15)
		anim.speed_scale = 1.0
	elif hspeed > 3.0:
		_play("Run", 0.15)
		anim.speed_scale = clampf(hspeed / RUN_ANIM_SPEED, 0.8, 1.8)
	elif hspeed > 0.25:
		_play("Walk", 0.15)
		anim.speed_scale = clampf(hspeed / WALK_ANIM_SPEED, 0.6, 2.2)
	else:
		_play("Idle", 0.25)
		anim.speed_scale = 1.0


func _play(anim_name: String, blend: float) -> void:
	if anim.current_animation != anim_name:
		anim.play(anim_name, blend)


func _on_animation_finished(anim_name: StringName) -> void:
	if anim_name == &"Attack":
		attacking = false


func _update_shake(delta: float) -> void:
	if shake > 0.0:
		shake = maxf(shake - delta, 0.0)
		var s := shake * 0.3
		camera.h_offset = randf_range(-s, s)
		camera.v_offset = randf_range(-s, s)
	else:
		camera.h_offset = 0.0
		camera.v_offset = 0.0


func respawn() -> void:
	global_position = spawn_point
	velocity = Vector3.ZERO
