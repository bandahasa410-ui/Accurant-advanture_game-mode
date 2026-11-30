extends Area3D
## Kristal yang bisa dikumpulkan. Berputar, melayang, dan hilang saat disentuh pemain.

signal collected

var visual: Node3D
var _t := 0.0
var _taken := false


func _ready() -> void:
	_t = randf() * TAU
	var shape := SphereShape3D.new()
	shape.radius = 0.7
	var col := CollisionShape3D.new()
	col.shape = shape
	col.position.y = 0.8
	add_child(col)

	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(0.5, 0.92, 1.0)
	mat.emission_enabled = true
	mat.emission = Color(0.25, 0.75, 1.0)
	mat.emission_energy_multiplier = 1.4
	mat.diffuse_mode = BaseMaterial3D.DIFFUSE_TOON

	visual = Node3D.new()
	visual.position.y = 0.9
	add_child(visual)
	for s in [1.0, -1.0]:
		var cone := CylinderMesh.new()
		cone.top_radius = 0.0
		cone.bottom_radius = 0.26
		cone.height = 0.4
		cone.radial_segments = 6
		cone.rings = 1
		var mi := MeshInstance3D.new()
		mi.mesh = cone
		mi.material_override = mat
		mi.position.y = 0.2 * s
		if s < 0.0:
			mi.rotation.x = PI
		visual.add_child(mi)
	body_entered.connect(_on_body_entered)


func _process(delta: float) -> void:
	if _taken:
		return
	_t += delta
	visual.rotation.y += delta * 1.8
	visual.position.y = 0.9 + sin(_t * 2.0) * 0.12


func _on_body_entered(body: Node3D) -> void:
	if _taken or not body.is_in_group("player"):
		return
	_taken = true
	collected.emit()
	set_deferred("monitoring", false)
	var tw := create_tween().set_parallel(true)
	tw.tween_property(visual, "scale", Vector3.ONE * 1.8, 0.25)
	tw.tween_property(visual, "position:y", visual.position.y + 0.8, 0.25)
	tw.chain().tween_callback(queue_free)
