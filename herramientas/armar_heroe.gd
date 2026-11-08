# Junta las animaciones de Mixamo de un héroe (un FBX por animación, todos "With Skin") en un
# solo assets/heroes/<clase>.glb, que el juego usa solo si existe.
# - La primera animación aporta el modelo y el esqueleto; de las demás se toma solo el movimiento.
# - Las animaciones que se repiten (idle, run, strafe) quedan en el lugar: se le saca el avance a la cadera.
# - La malla se aliviana a unos 40 000 triángulos (la compu de David tiene gráficos integrados).
#
# Uso, desde la carpeta del proyecto:
#   godot --headless --path . -s herramientas/armar_heroe.gd -- mago idle="C:/…/Idle.fbx" run="C:/…/Run.fbx" attack=… skill=… ult=… death=… death_b=…
# Nombres que usa el juego: idle, run (o strafe), attack, skill, ult (si falta usa skill), death (y death_b, opcional).
extends SceneTree

const LOOPS = ["idle", "run", "strafe"]
const TRI_TARGET := 40000

func _initialize() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size() < 2:
		push_error("Uso: -- <clase> idle=archivo.fbx run=archivo.fbx …")
		quit(1)
		return
	var clase: String = args[0]
	var anims := []          # [nombre, ruta]
	for a in args.slice(1):
		var kv: PackedStringArray = a.split("=", true, 1)
		anims.append([kv[0], kv[1].trim_prefix("\"").trim_suffix("\"")])

	# modelo y esqueleto: los de la primera animación
	var base: Node = load_fbx(anims[0][1])
	if base == null:
		quit(1)
		return
	var ap: AnimationPlayer = base.find_children("*", "AnimationPlayer", true, false)[0]
	var lib := AnimationLibrary.new()
	for pair in anims:
		var src: Node = base if pair == anims[0] else load_fbx(pair[1])
		if src == null:
			quit(1)
			return
		var sap: AnimationPlayer = src.find_children("*", "AnimationPlayer", true, false)[0]
		var an: Animation = sap.get_animation(sap.get_animation_list()[0]).duplicate(true)
		an.loop_mode = Animation.LOOP_LINEAR if pair[0] in LOOPS else Animation.LOOP_NONE
		if pair[0] in LOOPS:
			in_place(an)
		lib.add_animation(pair[0], an)
		print("animación %s: %.2f s (%s)" % [pair[0], an.length, pair[1].get_file()])
		if src != base:
			src.free()
	for l in ap.get_animation_library_list():
		ap.remove_animation_library(l)
	ap.add_animation_library("", lib)

	for mi in base.find_children("*", "MeshInstance3D", true, false):
		lighten(mi)

	var out := "res://assets/heroes/%s.glb" % clase
	var doc := GLTFDocument.new()
	var st := GLTFState.new()
	var err := doc.append_from_scene(base, st)
	if err == OK:
		err = doc.write_to_filesystem(st, out)
	print("guardado %s: %s" % [out, error_string(err)])
	base.free()
	quit(0 if err == OK else 1)

func load_fbx(path: String) -> Node:
	var doc := FBXDocument.new()
	var st := FBXState.new()
	var err := doc.append_from_file(path, st)
	if err != OK:
		push_error("No pude leer %s: %s" % [path, error_string(err)])
		return null
	return doc.generate_scene(st)

# la cadera no avanza: el juego mueve al personaje, la animación solo mueve las piernas
func in_place(an: Animation) -> void:
	for t in an.get_track_count():
		if an.track_get_type(t) != Animation.TYPE_POSITION_3D or not String(an.track_get_path(t)).ends_with("Hips"):
			continue
		var first: Vector3 = an.track_get_key_value(t, 0)
		for k in an.track_get_key_count(t):
			var v: Vector3 = an.track_get_key_value(t, k)
			an.track_set_key_value(t, k, Vector3(first.x, v.y, first.z))

# simplifica la malla (con meshoptimizer, el mismo que usa Godot para los LOD) y saca los vértices que sobran
func lighten(mi: MeshInstance3D) -> void:
	var src: Mesh = mi.mesh
	var im := ImporterMesh.new()
	for s in src.get_surface_count():
		im.add_surface(Mesh.PRIMITIVE_TRIANGLES, src.surface_get_arrays(s), [], {}, src.surface_get_material(s))
	var tris0 := 0
	for s in im.get_surface_count():
		tris0 += (im.get_surface_arrays(s)[Mesh.ARRAY_INDEX] as PackedInt32Array).size() / 3
	if tris0 <= TRI_TARGET:
		return
	im.generate_lods(25.0, 60.0, [])
	var out := ArrayMesh.new()
	var tris1 := 0
	for s in im.get_surface_count():
		var arr: Array = im.get_surface_arrays(s)
		var idx: PackedInt32Array = arr[Mesh.ARRAY_INDEX]
		# el primer nivel de detalle que quede por debajo del objetivo
		var want := float(TRI_TARGET) * idx.size() / 3.0 / tris0
		for l in im.get_surface_lod_count(s):
			var li: PackedInt32Array = im.get_surface_lod_indices(s, l)
			idx = li
			if li.size() / 3.0 <= want:
				break
		var nv: int = (arr[Mesh.ARRAY_VERTEX] as PackedVector3Array).size()
		var remap := PackedInt32Array()
		remap.resize(nv)
		remap.fill(-1)
		var keep := PackedInt32Array()
		var new_idx := PackedInt32Array()
		new_idx.resize(idx.size())
		for i in idx.size():
			var o := idx[i]
			if remap[o] < 0:
				remap[o] = keep.size()
				keep.append(o)
			new_idx[i] = remap[o]
		var na := []
		na.resize(Mesh.ARRAY_MAX)
		for a in Mesh.ARRAY_MAX:
			var col = arr[a]
			if col == null or a == Mesh.ARRAY_INDEX:
				continue
			var per := 1
			if a == Mesh.ARRAY_TANGENT:
				per = 4
			elif a == Mesh.ARRAY_BONES or a == Mesh.ARRAY_WEIGHTS:
				per = col.size() / nv
			var dst = col.duplicate()
			dst.resize(keep.size() * per)
			for j in keep.size():
				for c in per:
					dst[j * per + c] = col[keep[j] * per + c]
			na[a] = dst
		na[Mesh.ARRAY_INDEX] = new_idx
		out.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, na)
		out.surface_set_material(s, im.get_surface_material(s))
		tris1 += new_idx.size() / 3
		print("malla: %d vértices → %d, %d triángulos → %d" % [nv, keep.size(), tris0, tris1])
	mi.mesh = out
