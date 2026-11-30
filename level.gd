extends Node3D
## Lembah Latihan: arena uji coba (tangga, pilar lompat, menara, boneka latihan, kristal).
## Isi fungsi _build() dibuat otomatis dari tata letak; angka-angkanya boleh diubah.

const CrystalScript := preload("res://scripts/crystal.gd")
const DummyScript := preload("res://scripts/dummy.gd")

const COLORS := {
	"grass": Color(0.549, 0.753, 0.388),
	"grass_dark": Color(0.475, 0.69, 0.322),
	"path": Color(0.863, 0.776, 0.565),
	"dirt": Color(0.788, 0.659, 0.455),
	"stone": Color(0.69, 0.671, 0.631),
	"stone_dark": Color(0.561, 0.541, 0.51),
	"wood": Color(0.541, 0.353, 0.227),
	"wood_dark": Color(0.42, 0.263, 0.169),
	"leaf": Color(0.306, 0.604, 0.259),
	"leaf2": Color(0.404, 0.69, 0.298),
	"leaf3": Color(0.247, 0.529, 0.216),
	"rock": Color(0.631, 0.624, 0.596),
	"flag": Color(0.784, 0.196, 0.227),
	"bush": Color(0.353, 0.639, 0.275)
}

var _mats := {}


func _ready() -> void:
	_build()


func _build() -> void:
	_box(Vector3(0, -0.5, 0), Vector3(110, 1, 110), "grass", Vector3(0, 0, 0), true)
	_box(Vector3(0, 0.005, 13), Vector3(3, 0.03, 26), "path", Vector3(0, 0, 0), false)
	_cyl(Vector3(0, 0.01, 0), 2.6, 0.04, "path", false, 16, 2.6)
	_rock(Vector3(0, 0, 3), 0.28, 0)
	_rock(Vector3(1.763, 0, 2.427), 0.28, 37)
	_rock(Vector3(2.853, 0, 0.927), 0.28, 74)
	_rock(Vector3(2.853, 0, -0.927), 0.28, 111)
	_rock(Vector3(1.763, 0, -2.427), 0.28, 148)
	_rock(Vector3(0, 0, -3), 0.28, 185)
	_rock(Vector3(-1.763, 0, -2.427), 0.28, 222)
	_rock(Vector3(-2.853, 0, -0.927), 0.28, 259)
	_rock(Vector3(-2.853, 0, 0.927), 0.28, 296)
	_rock(Vector3(-1.763, 0, 2.427), 0.28, 333)
	_box(Vector3(0, 0.15, 9.3), Vector3(3, 0.3, 0.6), "stone", Vector3(0, 0, 0), false)
	_box(Vector3(0, 0.3, 9.9), Vector3(3, 0.6, 0.6), "stone_dark", Vector3(0, 0, 0), false)
	_box(Vector3(0, 0.45, 10.5), Vector3(3, 0.9, 0.6), "stone", Vector3(0, 0, 0), false)
	_box(Vector3(0, 0.6, 11.1), Vector3(3, 1.2, 0.6), "stone_dark", Vector3(0, 0, 0), false)
	_box(Vector3(0, 0.75, 11.7), Vector3(3, 1.5, 0.6), "stone", Vector3(0, 0, 0), false)
	_box(Vector3(0, 0.9, 12.3), Vector3(3, 1.8, 0.6), "stone_dark", Vector3(0, 0, 0), false)
	_wall(Vector3(0, 0.874, 10.7), Vector3(3, 0.2, 3.818), Vector3(-30.19, 0, 0))
	_box(Vector3(0, 0.9, 14.3), Vector3(4, 1.8, 4), "stone", Vector3(0, 0, 0), true)
	_box(Vector3(-4.446, 0.82, 14.3), Vector3(5.356, 0.3, 3), "stone_dark", Vector3(0, 0, 21.01), true)
	_box(Vector3(3.5, 1.2, 18), Vector3(2, 2.4, 2), "stone", Vector3(0, 0, 0), true)
	_box(Vector3(5.5, 1.5, 21), Vector3(2, 3, 2), "stone", Vector3(0, 0, 0), true)
	_box(Vector3(3, 1.8, 24), Vector3(2, 3.6, 2), "stone", Vector3(0, 0, 0), true)
	_box(Vector3(0, 2.1, 27), Vector3(4, 4.2, 4), "stone_dark", Vector3(0, 0, 0), true)
	_box(Vector3(0, 4.25, 27), Vector3(4.3, 0.1, 4.3), "stone", Vector3(0, 0, 0), true)
	_box(Vector3(0, 1.86, 14.3), Vector3(4.12, 0.12, 4.12), "grass_dark", Vector3(0, 0, 0), true)
	_box(Vector3(3.5, 2.46, 18), Vector3(2.12, 0.12, 2.12), "grass_dark", Vector3(0, 0, 0), true)
	_box(Vector3(5.5, 3.06, 21), Vector3(2.12, 0.12, 2.12), "grass_dark", Vector3(0, 0, 0), true)
	_box(Vector3(3, 3.66, 24), Vector3(2.12, 0.12, 2.12), "grass_dark", Vector3(0, 0, 0), true)
	_cyl(Vector3(1.5, 5.45, 28.3), 0.05, 2.4, "wood_dark", false, 6, 0.05)
	_box(Vector3(1.95, 6.25, 28.3), Vector3(0.9, 0.55, 0.04), "flag", Vector3(0, 0, 0), false)
	_cyl(Vector3(-9, 0.01, 6), 4.6, 0.04, "dirt", false, 20, 4.6)
	_cyl(Vector3(-4.67, 0.35, 8.5), 0.12, 0.7, "wood", true, 6, 0.12)
	_cyl(Vector3(-4, 0.35, 6), 0.12, 0.7, "wood", true, 6, 0.12)
	_cyl(Vector3(-4.67, 0.35, 3.5), 0.12, 0.7, "wood", true, 6, 0.12)
	_cyl(Vector3(-6.5, 0.35, 1.67), 0.12, 0.7, "wood", true, 6, 0.12)
	_cyl(Vector3(-9, 0.35, 1), 0.12, 0.7, "wood", true, 6, 0.12)
	_cyl(Vector3(-11.5, 0.35, 1.67), 0.12, 0.7, "wood", true, 6, 0.12)
	_cyl(Vector3(-13.33, 0.35, 3.5), 0.12, 0.7, "wood", true, 6, 0.12)
	_cyl(Vector3(-14, 0.35, 6), 0.12, 0.7, "wood", true, 6, 0.12)
	_cyl(Vector3(-13.33, 0.35, 8.5), 0.12, 0.7, "wood", true, 6, 0.12)
	_cyl(Vector3(-11.5, 0.35, 10.33), 0.12, 0.7, "wood", true, 6, 0.12)
	_cyl(Vector3(-9, 0.35, 11), 0.12, 0.7, "wood", true, 6, 0.12)
	_dummy(Vector3(-8, 0, 4.5), 150)
	_dummy(Vector3(-10.5, 0, 6.5), 120)
	_dummy(Vector3(-7.8, 0, 8.2), 200)
	_rock(Vector3(12, 0, 13), 1.4, 20)
	_rock(Vector3(14, 0, 15.5), 1.1, 70)
	_rock(Vector3(9, 0, 3.5), 1, 10)
	_crystal(Vector3(0, 0, 5))
	_crystal(Vector3(0, 1.92, 14.3))
	_crystal(Vector3(3.5, 2.52, 18))
	_crystal(Vector3(3, 3.72, 24))
	_crystal(Vector3(0, 4.3, 26.6))
	_crystal(Vector3(-12.5, 0, 2.5))
	_crystal(Vector3(12, 1.19, 13))
	_crystal(Vector3(8, 0, -6))
	_tree(Vector3(11.15, 0, -28.12), 0.95, 1)
	_tree(Vector3(-28.84, 0, -22.31), 1.21, 0)
	_tree(Vector3(7.24, 0, -27.62), 0.85, 1)
	_tree(Vector3(0.43, 0, -28.01), 0.91, 3)
	_tree(Vector3(-22.36, 0, 14.19), 1.25, 0)
	_tree(Vector3(20.7, 0, -18.03), 1.03, 2)
	_tree(Vector3(-27.56, 0, 41.79), 0.99, 0)
	_tree(Vector3(-9.61, 0, -3.08), 0.99, 2)
	_tree(Vector3(24.57, 0, 24.73), 1.09, 3)
	_tree(Vector3(-33.7, 0, -8.01), 1.15, 2)
	_tree(Vector3(-36.33, 0, -12.91), 0.96, 0)
	_tree(Vector3(28.43, 0, 34.99), 1.01, 3)
	_tree(Vector3(10.85, 0, -2.64), 1, 1)
	_tree(Vector3(13.61, 0, 22.64), 1.18, 0)
	_tree(Vector3(8.73, 0, -17.16), 1.2, 1)
	_tree(Vector3(-3.02, 0, -9.75), 1.31, 1)
	_tree(Vector3(14.77, 0, 33.21), 1.23, 1)
	_tree(Vector3(25.74, 0, 30.38), 1.02, 0)
	_tree(Vector3(-23.12, 0, 40.72), 1.28, 2)
	_tree(Vector3(-22.99, 0, 7.44), 1.29, 3)
	_tree(Vector3(19.6, 0, 10.42), 1.21, 3)
	_tree(Vector3(31.83, 0, -0.04), 0.92, 1)
	_tree(Vector3(0.76, 0, -23.18), 0.83, 0)
	_tree(Vector3(-27.77, 0, -18), 1.17, 0)
	_tree(Vector3(-9.22, 0, 14.69), 1.06, 2)
	_tree(Vector3(37.69, 0, 34.56), 0.81, 0)
	_tree(Vector3(14.54, 0, 10.27), 0.95, 2)
	_tree(Vector3(-31.08, 0, 2.61), 1.05, 2)
	_tree(Vector3(37.75, 0, 27.15), 1.08, 0)
	_tree(Vector3(29.64, 0, -7.62), 1.15, 1)
	_tree(Vector3(-27.77, 0, 27.19), 1.1, 0)
	_tree(Vector3(-31.05, 0, -2.78), 1.34, 2)
	_tree(Vector3(-20.84, 0, -11.93), 1.11, 0)
	_tree(Vector3(-33.15, 0, 6.45), 0.84, 1)
	_tree(Vector3(-29.73, 0, 5.65), 1.1, 2)
	_tree(Vector3(37.15, 0, 39.67), 1.22, 1)
	_tree(Vector3(17.04, 0, -0.08), 1.17, 2)
	_tree(Vector3(-30.32, 0, -13.15), 0.99, 1)
	_tree(Vector3(16.63, 0, -25.58), 0.84, 0)
	_tree(Vector3(28.77, 0, -24.69), 0.93, 3)
	_tree(Vector3(-22.86, 0, -20.08), 1.31, 3)
	_tree(Vector3(-7.44, 0, -22.93), 1.16, 2)
	_tree(Vector3(18.33, 0, 20.5), 1.34, 0)
	_tree(Vector3(-35.15, 0, 24.62), 1.24, 0)
	_tree(Vector3(-20.11, 0, -15.73), 1.05, 3)
	_tree(Vector3(-25.32, 0, 4.7), 1.28, 0)
	_tree(Vector3(-4.55, 0, 34.6), 1.1, 0)
	_tree(Vector3(-38.82, 0, -23.01), 1.21, 1)
	_tree(Vector3(-22.9, 0, 0.08), 0.83, 3)
	_tree(Vector3(-39.83, 0, -0.72), 1.31, 3)
	_tree(Vector3(-17.18, 0, 22.24), 1.2, 3)
	_tree(Vector3(-27.62, 0, -7.75), 1.33, 0)
	_tree(Vector3(19.84, 0, -25.71), 1.12, 1)
	_tree(Vector3(-34.56, 0, 34.64), 1.02, 1)
	_tree(Vector3(-33.44, 0, 19.3), 1.11, 2)
	_tree(Vector3(34.78, 0, -14.68), 1.19, 1)
	_tree(Vector3(-18.75, 0, -20.18), 1.16, 3)
	_tree(Vector3(-14.71, 0, 26.39), 0.84, 3)
	_tree(Vector3(-32, 0, 10.32), 1.08, 1)
	_tree(Vector3(34.66, 0, 36.06), 1.28, 2)
	_tree(Vector3(-17.2, 0, 2.86), 1.1, 2)
	_tree(Vector3(8.93, 0, 44.04), 1.16, 0)
	_tree(Vector3(34.54, 0, -22.23), 1.28, 2)
	_tree(Vector3(4.26, 0, -9.57), 1.13, 2)
	_tree(Vector3(-23.71, 0, 17.57), 0.95, 3)
	_tree(Vector3(-19.91, 0, 38.11), 0.83, 3)
	_tree(Vector3(-13.32, 0, -20.19), 1.34, 1)
	_tree(Vector3(-5.79, 0, -29.27), 0.84, 1)
	_tree(Vector3(3.65, 0, 32.59), 1.12, 1)
	_tree(Vector3(-10.83, 0, 39.98), 1.33, 0)
	_bush(Vector3(23.94, 0, -7.4), 0.54)
	_bush(Vector3(-23.83, 0, 26.81), 0.76)
	_bush(Vector3(-20.73, 0, 35.79), 0.75)
	_bush(Vector3(28.57, 0, 28.65), 0.76)
	_bush(Vector3(-28.51, 0, 24.19), 0.57)
	_bush(Vector3(25.85, 0, 28.13), 0.75)
	_bush(Vector3(18.64, 0, -3.99), 0.73)
	_bush(Vector3(-23.51, 0, 32.33), 0.75)
	_bush(Vector3(-16.65, 0, 29), 0.61)
	_bush(Vector3(-11.69, 0, 27.72), 0.53)
	_bush(Vector3(-28.58, 0, -8.41), 0.56)
	_bush(Vector3(21.86, 0, 38.01), 0.55)
	_bush(Vector3(28.87, 0, 12.17), 0.78)
	_bush(Vector3(-23.08, 0, 38.22), 0.51)
	_bush(Vector3(27.75, 0, -4.07), 0.49)
	_bush(Vector3(-11.18, 0, 16.37), 0.63)
	_bush(Vector3(-14.72, 0, 22.53), 0.45)
	_bush(Vector3(25.53, 0, 12.31), 0.7)
	_bush(Vector3(14.52, 0, 20.24), 0.58)
	_bush(Vector3(-25.8, 0, 19.85), 0.57)
	_bush(Vector3(-11.17, 0, 30.88), 0.7)
	_bush(Vector3(-11.98, 0, -1.44), 0.59)
	_rock(Vector3(-6.83, 0, -5.19), 0.46, 215)
	_rock(Vector3(11.55, 0, 0.4), 0.77, 89)
	_rock(Vector3(3.36, 0, -24.97), 0.54, 220)
	_rock(Vector3(20, 0, 15.65), 0.56, 226)
	_rock(Vector3(-4.05, 0, -10.68), 0.64, 86)
	_rock(Vector3(11.12, 0, -5.99), 0.73, 317)
	_rock(Vector3(-11.54, 0, 29.83), 0.78, 344)
	_rock(Vector3(-13.27, 0, 29.04), 0.47, 23)
	_rock(Vector3(-17.86, 0, 6.83), 0.82, 37)
	_rock(Vector3(-3.12, 0, 34.37), 0.69, 356)
	_rock(Vector3(-24.67, 0, 21.07), 0.85, 54)
	_rock(Vector3(19.49, 0, -10.34), 0.8, 356)
	_wall(Vector3(0, 3, 47), Vector3(100, 8, 1), Vector3(0, 0, 0))
	_wall(Vector3(0, 3, -32), Vector3(100, 8, 1), Vector3(0, 0, 0))
	_wall(Vector3(43, 3, 7), Vector3(1, 8, 90), Vector3(0, 0, 0))
	_wall(Vector3(-43, 3, 7), Vector3(1, 8, 90), Vector3(0, 0, 0))


# ---------------------------------------------------------------- pembuat bentuk
func _mat(mat_name: String) -> StandardMaterial3D:
	if not _mats.has(mat_name):
		var m := StandardMaterial3D.new()
		m.albedo_color = COLORS[mat_name]
		m.diffuse_mode = BaseMaterial3D.DIFFUSE_TOON
		m.specular_mode = BaseMaterial3D.SPECULAR_DISABLED
		m.roughness = 1.0
		_mats[mat_name] = m
	return _mats[mat_name]


func _solid(mesh: Mesh, shape: Shape3D, pos: Vector3, rot_deg: Vector3, mat_name: String) -> Node3D:
	var root: Node3D
	if shape:
		var body := StaticBody3D.new()
		var col := CollisionShape3D.new()
		col.shape = shape
		body.add_child(col)
		root = body
	else:
		root = Node3D.new()
	var mi := MeshInstance3D.new()
	mi.mesh = mesh
	mi.material_override = _mat(mat_name)
	root.add_child(mi)
	root.position = pos
	root.rotation_degrees = rot_deg
	add_child(root)
	return root


func _box(pos: Vector3, size: Vector3, mat_name: String, rot_deg := Vector3.ZERO, collide := true) -> void:
	var mesh := BoxMesh.new()
	mesh.size = size
	var shape: BoxShape3D = null
	if collide:
		shape = BoxShape3D.new()
		shape.size = size
	_solid(mesh, shape, pos, rot_deg, mat_name)


func _cyl(pos: Vector3, radius: float, height: float, mat_name: String, collide := true, sides := 10, top := -1.0) -> void:
	var mesh := CylinderMesh.new()
	mesh.bottom_radius = radius
	mesh.top_radius = radius if top < 0.0 else top
	mesh.height = height
	mesh.radial_segments = sides
	mesh.rings = 1
	var shape: CylinderShape3D = null
	if collide:
		shape = CylinderShape3D.new()
		shape.radius = radius
		shape.height = height
	_solid(mesh, shape, pos, Vector3.ZERO, mat_name)


func _cone(pos: Vector3, radius: float, height: float, mat_name: String, sides := 8) -> void:
	_cyl(pos, radius, height, mat_name, false, sides, 0.0)


func _tree(pos: Vector3, s: float, kind: int) -> void:
	_cyl(pos + Vector3(0, 0.8 * s, 0), 0.22 * s, 1.6 * s, "wood", true, 7)
	var leaf: String = ["leaf", "leaf2", "leaf3", "leaf2"][kind % 4]
	if kind == 3:
		var crown := SphereMesh.new()
		crown.radius = 1.35 * s
		crown.height = 2.4 * s
		crown.radial_segments = 8
		crown.rings = 4
		_solid(crown, null, pos + Vector3(0, 2.6 * s, 0), Vector3.ZERO, leaf)
	else:
		for i in 3:
			var r := (1.45 - 0.38 * i) * s
			_cone(pos + Vector3(0, (1.3 + 0.8 * i) * s + 0.75 * s, 0), r, 1.5 * s, leaf)


func _rock(pos: Vector3, r: float, rot_y: float) -> void:
	var mesh := SphereMesh.new()
	mesh.radius = r
	mesh.height = 1.2 * r
	mesh.radial_segments = 7
	mesh.rings = 3
	var shape := CylinderShape3D.new()
	shape.radius = 0.85 * r
	shape.height = 1.2 * r
	_solid(mesh, shape, pos + Vector3(0, 0.25 * r, 0), Vector3(0, rot_y, 0), "rock")


func _bush(pos: Vector3, r: float) -> void:
	var mesh := SphereMesh.new()
	mesh.radius = r
	mesh.height = 1.5 * r
	mesh.radial_segments = 8
	mesh.rings = 4
	_solid(mesh, null, pos + Vector3(0, 0.45 * r, 0), Vector3.ZERO, "bush")


func _crystal(pos: Vector3) -> void:
	var c := CrystalScript.new() as Node3D
	c.add_to_group("crystal")
	c.position = pos
	add_child(c)


func _dummy(pos: Vector3, rot_y: float) -> void:
	var d := DummyScript.new() as Node3D
	d.position = pos
	d.rotation_degrees.y = rot_y
	add_child(d)


func _wall(pos: Vector3, size: Vector3, rot_deg := Vector3.ZERO) -> void:
	var body := StaticBody3D.new()
	var col := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = size
	col.shape = shape
	body.add_child(col)
	body.position = pos
	body.rotation_degrees = rot_deg
	add_child(body)
