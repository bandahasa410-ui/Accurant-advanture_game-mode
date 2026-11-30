extends StaticBody3D
## Boneka latihan: goyang saat dipukul, tumbang setelah 3 pukulan, lalu berdiri lagi.

signal knocked_down

const MAX_HP := 3

var hp := MAX_HP
var down := false
var pivot: Node3D
var col: CollisionShape3D
var mats: Array[StandardMaterial3D] = []


func _ready() -> void:
	add_to_group("hittable")
	var shape := CylinderShape3D.new()
	shape.radius = 0.35
	shape.height = 1.7
	col = CollisionShape3D.new()
	col.shape = shape
	col.position.y = 0.85
	add_child(col)

	pivot = Node3D.new()
	add_child(pivot)
	var wood := _mat(Color(0.55, 0.36, 0.22))
	var straw := _mat(Color(0.88, 0.74, 0.44))
	var rope := _mat(Color(0.42, 0.27, 0.17))
	_part(_cylinder(0.07, 0.07, 1.0), wood, Vector3(0, 0.5, 0))
	_part(_cylinder(0.30, 0.38, 0.12), wood, Vector3(0, 0.06, 0))
	var body := CapsuleMesh.new()
	body.radius = 0.28
	body.height = 0.85
	body.radial_segments = 10
	body.rings = 3
	_part(body, straw, Vector3(0, 1.2, 0))
	var head := SphereMesh.new()
	head.radius = 0.2
	head.height = 0.4
	head.radial_segments = 10
	head.rings = 5
	_part(head, straw, Vector3(0, 1.8, 0))
	var arms := BoxMesh.new()
	arms.size = Vector3(1.0, 0.08, 0.08)
	_part(arms, wood, Vector3(0, 1.38, 0))
	_part(_cylinder(0.29, 0.29, 0.06), rope, Vector3(0, 1.05, 0))


func _mat(c: Color) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = c
	m.diffuse_mode = BaseMaterial3D.DIFFUSE_TOON
	m.specular_mode = BaseMaterial3D.SPECULAR_DISABLED
	mats.append(m)
	return m


func _cylinder(top: float, bottom: float, height: float) -> CylinderMesh:
	var c := CylinderMesh.new()
	c.top_radius = top
	c.bottom_radius = bottom
	c.height = height
	c.radial_segments = 10
	c.rings = 1
	return c


func _part(mesh: Mesh, mat: Material, pos: Vector3) -> void:
	var mi := MeshInstance3D.new()
	mi.mesh = mesh
	mi.material_override = mat
	mi.position = pos
	pivot.add_child(mi)


## Dipanggil pemain saat pedang mengenai boneka. dir = arah pukulan.
func hit(dir: Vector3) -> void:
	if down:
		return
	hp -= 1
	_flash()
	var axis := Vector3.UP.cross(dir)
	if axis.length() < 0.01:
		axis = Vector3.RIGHT
	axis = axis.normalized()
	var tw := create_tween()
	if hp <= 0:
		down = true
		col.set_deferred("disabled", true)
		tw.tween_property(pivot, "quaternion", Quaternion(axis, deg_to_rad(85.0)), 0.45) \
			.set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)
		tw.tween_interval(2.5)
		tw.tween_callback(_stand_up)
		knocked_down.emit()
	else:
		tw.tween_property(pivot, "quaternion", Quaternion(axis, deg_to_rad(20.0)), 0.07)
		tw.tween_property(pivot, "quaternion", Quaternion.IDENTITY, 0.6) \
			.set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)


func _flash() -> void:
	for m in mats:
		m.emission_enabled = true
		m.emission = Color.WHITE
		m.emission_energy_multiplier = 1.0
	var tw := create_tween()
	tw.tween_interval(0.09)
	tw.tween_callback(_unflash)


func _unflash() -> void:
	for m in mats:
		m.emission_enabled = false


func _stand_up() -> void:
	hp = MAX_HP
	down = false
	col.set_deferred("disabled", false)
	var tw := create_tween()
	tw.tween_property(pivot, "quaternion", Quaternion.IDENTITY, 0.5) \
		.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
