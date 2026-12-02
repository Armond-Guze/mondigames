extends RefCounted

const Prop = preload("res://prop_mesh.gd")

static func build(parent: Node3D) -> void:
	var steel := Prop.material(Color("#384341"), 0.38)
	var sheet := Prop.material(Color("#9caaa1"), 0.25)
	var glass := Prop.material(Color("#425e68"), 0.35, 0.23)
	var orange := Prop.material(Color("#be803c"), 0.26)
	var paint := Prop.material(Color("#dfbf83"))
	Prop.finish(sheet, preload("res://art/enamel.jpg"), 0.55)
	Prop.finish(orange, preload("res://art/enamel.jpg"), 0.9)
	Prop.block(parent, Vector3(0, 3.6, -13.9), Vector3(22.8, 7.2, 2.1), sheet)
	Prop.block(parent, Vector3(0, 7.2, -14), Vector3(23.3, 0.22, 3.0), steel)
	for x in [-7, 0, 7]:
		var door := Vector3(x, 1.78, -12.68)
		Prop.block(parent, door, Vector3(5.0, 3.52, 0.10), steel)
		for strip in range(13):
			Prop.block(parent, door + Vector3(0, strip * 0.24 - 1.51, 0.07), Vector3(4.7, 0.21, 0.05), sheet)
		Prop.block(parent, Vector3(x, 3.8, -12.39), Vector3(5.7, 0.13, 0.78), steel)
		for pane in range(4):
			Prop.block(parent, Vector3(x + (pane - 1.5) * 1.17, 5.96, -12.8), Vector3(1.08, 0.86, 0.14), glass)
		var number := Label3D.new()
		number.text = "BAY   %02d" % (2 + int(x / 7))
		number.font_size = 96
		number.pixel_size = 0.005
		number.outline_size = 0
		number.modulate = Color("#efdab4")
		number.position = Vector3(x, 4.62, -12.66)
		parent.add_child(number)
	for x in [-10.2, 10.2]:
		Prop.block(parent, Vector3(x, 3.8, -7), Vector3(0.36, 7.6, 0.42), orange)
		for z in [-7.6, -6.4]:
			Prop.block(parent, Vector3(x, 0.5, z), Vector3(0.36, 1.0, 0.36), steel)
	for y in [7.1, 8.25]:
		Prop.block(parent, Vector3(0, y, -7), Vector3(20.9, 0.22, 0.36), orange)
	for i in range(16):
		var brace := Prop.block(parent, Vector3((i - 7.5) * 1.28, 7.68, -7), Vector3(0.105, 1.69, 0.13), orange)
		brace.rotation.z = 0.84 if i % 2 == 0 else -0.84
	for i in range(9):
		for x in [-7.3, 7.3]:
			Prop.block(parent, Vector3(x, 0.015, -10.5 + 2.6 * i), Vector3(0.11, 0.009, 1.1), paint)
