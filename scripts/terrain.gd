# Terreno del Imperio de la Luz a escala real (6,2 × 4,3 km, plano de David en diseño/imperio/).
# La altura, el color del suelo, el bioma y la franja de nivel se hornean una sola vez con
# herramientas/generar_imperio.gd en assets/imperio/mundo.bin; acá solo se leen.
# La malla se arma por pedazos de 128 m alrededor de la cámara (con menos detalle lejos)
# y un relieve grueso de todo el reino se ve en el horizonte.
# Coordenadas: x = este, z = sur (el norte es -z). Lumen está en (0, 0).
extends RefCounted

const DATA_PATH := "res://assets/imperio/mundo.bin"
const TRAZADOS_PATH := "res://assets/imperio/trazados.json"   # caminos, ríos, cruces y puentes
const LUGARES_PATH := "res://assets/imperio/lugares.json"     # lugares del plano con su posición en metros
const MPP := 5.1546                 # metros por píxel del plano (1200 × 840 px)
const ORIGIN_X := 979.0             # píxel de Lumen en el plano
const ORIGIN_Z := 474.2
const RES := 4.0                    # metros entre vértices
const W := 1547                     # celdas de este a oeste
const HN := 1083                    # celdas de norte a sur
const X0 := -ORIGIN_X * MPP         # esquina noroeste del plano
const Z0 := -ORIGIN_Z * MPP
const SIZE_X := (W - 1) * RES
const SIZE_Z := (HN - 1) * RES
const MIN_X := X0 + 30.0            # límites donde puede pararse el jugador
const MAX_X := X0 + SIZE_X - 30.0
const MIN_Z := Z0 + 30.0
const MAX_Z := Z0 + SIZE_Z - 30.0
const WATER := 0.0                  # nivel del agua (mar, humedales)
const CHUNK := 32                  # celdas por pedazo de malla (32 × 4 m = 128 m)
const CHUNK_M := CHUNK * RES
const NCX := 49                     # pedazos de este a oeste
const NCZ := 34                     # pedazos de norte a sur
const VIEW_R := 620.0               # hasta dónde se arma la malla fina; más allá, el horizonte

# biomas del plano (en mundo.bin; el Cañadón y el Abismo vienen separados)
const MAR := 0
const SALVAJES := 1
const ABISMO := 2
const PRADERA := 3
const BOSQUE := 4
const TAIGA := 5
const TUNDRA := 6
const GLACIAR := 7
const DESIERTO := 8
const HUMEDAL := 9
const CANADON := 10
# bioma del plano -> bioma del juego (define flora, vetas y decoración)
const GAME_BIOME = {0: "mar", 1: "frontera", 2: "frontera", 3: "pradera", 4: "bosque", 5: "montana", 6: "montana",
	7: "nieve", 8: "desierto", 9: "playa", 10: "canadon"}
const BIOME_NAMES = {0: "Mar", 1: "Tierras Salvajes", 2: "Abismo", 3: "Praderas de la Luz", 4: "Bosque templado",
	5: "Taiga", 6: "Tundra", 7: "Glaciar", 8: "Desierto", 9: "Humedal", 10: "Cañadón"}

# caminos, ríos, cruces y puentes del plano (de assets/imperio/trazados.json)
static var ROADS: Array = []          # cada camino: Array de Vector2
static var JUNCTIONS: Array = []      # cruces de caminos (Vector2)
static var BRIDGES: Array = []        # {"c": Vector2, "dir": Vector2, "river_hw": float, "level": float}
static var inst = null                # el terreno cargado (para las consultas estáticas)

var hf := PackedFloat32Array()       # altura de cada celda
var cb := PackedByteArray()          # color del suelo (RGB)
var bb := PackedByteArray()          # bioma
var tb := PackedByteArray()          # franja de nivel del plano (3 = 1–15 … 7 = 61–75)
var rd := PackedByteArray()          # distancia al camino más cercano (m, hasta 255)
var rv := PackedByteArray()          # distancia al centro del río más cercano (m, hasta 255)
var wl := PackedFloat32Array()       # altura del agua del río (0 = sin río: ahí manda el mar)
var zb := PackedByteArray()          # región política (zonas.png)
var noise2 := FastNoiseLite.new()
var water_mat: Material

# malla por pedazos
var parent: Node3D
var mat: Material
var chunks := {}                     # Vector2i -> {"node", "lod"}
var horizon: MeshInstance3D
var last_spot := Vector2i(1 << 30, 0)
var pending := false

func _init() -> void:
	noise2.seed = 23
	noise2.frequency = 0.02
	noise2.fractal_octaves = 2
	load_data()
	load_trazados()
	inst = self

func load_data() -> void:
	var n := W * HN
	var f := FileAccess.open_compressed(DATA_PATH, FileAccess.READ, FileAccess.COMPRESSION_ZSTD)
	if f == null:
		push_error("Falta %s: corré herramientas/generar_imperio.gd" % DATA_PATH)
		hf.resize(n)
		cb.resize(n * 3)
		bb.resize(n)
		tb.resize(n)
		rd.resize(n)
		rd.fill(255)
		rv.resize(n)
		rv.fill(255)
		wl.resize(n)
		zb.resize(n)
		return
	var magic := f.get_buffer(4).get_string_from_ascii()
	var w := f.get_32()
	var h := f.get_32()
	if magic != "IMP4" or w != W or h != HN:
		push_error("%s no coincide con terrain.gd: volvé a generarlo" % DATA_PATH)
	hf = f.get_buffer(n * 4).to_float32_array()
	cb = f.get_buffer(n * 3)
	bb = f.get_buffer(n)
	tb = f.get_buffer(n)
	rd = f.get_buffer(n)
	rv = f.get_buffer(n)
	wl = f.get_buffer(n * 4).to_float32_array()
	zb = f.get_buffer(n)

func load_trazados() -> void:
	ROADS = []
	JUNCTIONS = []
	BRIDGES = []
	var data = JSON.parse_string(FileAccess.get_file_as_string(TRAZADOS_PATH))
	if typeof(data) != TYPE_DICTIONARY:
		push_error("Falta %s: corré herramientas/generar_imperio.gd" % TRAZADOS_PATH)
		return
	for c in data.caminos:
		var pts := []
		for q in c:
			pts.append(Vector2(q[0], q[1]))
		if pts.size() >= 2:
			ROADS.append(pts)
	for q in data.cruces:
		JUNCTIONS.append(Vector2(q[0], q[1]))
	for b in data.puentes:
		BRIDGES.append({"c": Vector2(b.x, b.z), "dir": Vector2(b.dx, b.dz).normalized(), "river_hw": float(b.ancho_rio), "level": float(b.nivel)})

# ----------------------------------------------------------------- consultas
func hc(i: int, j: int) -> float:
	return hf[j * W + i]

func ci_of(x: float) -> int:
	return clampi(int(round((x - X0) / RES)), 0, W - 1)

func cj_of(z: float) -> int:
	return clampi(int(round((z - Z0) / RES)), 0, HN - 1)

# altura interpolada en cualquier punto (para personajes, enemigos y apuntado)
func height(x: float, z: float) -> float:
	var fx: float = clamp((x - X0) / RES, 0.0, W - 1.001)
	var fz: float = clamp((z - Z0) / RES, 0.0, HN - 1.001)
	var i := int(fx)
	var j := int(fz)
	var tx := fx - i
	var tz := fz - j
	var k := j * W + i
	var a := hf[k]
	var b := hf[k + 1]
	var c := hf[k + W]
	var d := hf[k + W + 1]
	return lerp(lerp(a, b, tx), lerp(c, d, tx), tz)

func ground(x: float, z: float) -> float:
	return max(height(x, z), water_at(x, z))

# altura del agua en un punto: la de un río si hay, si no el nivel del mar
func water_at(x: float, z: float) -> float:
	return max(WATER, wl[cj_of(z) * W + ci_of(x)])

# pendiente en la celda más cercana (subida por metro)
func slope(x: float, z: float) -> float:
	var i := clampi(ci_of(x), 1, W - 2)
	var j := clampi(cj_of(z), 1, HN - 2)
	var k := j * W + i
	var dx := (hf[k + 1] - hf[k - 1]) / (2.0 * RES)
	var dz := (hf[k + W] - hf[k - W]) / (2.0 * RES)
	return Vector2(dx, dz).length()

func color_c(i: int, j: int) -> Color:
	var o := (j * W + i) * 3
	return Color8(cb[o], cb[o + 1], cb[o + 2])

func color_at(x: float, z: float) -> Color:
	return color_c(ci_of(x), cj_of(z))

# bioma del plano en un punto (MAR, PRADERA, …)
func braw(x: float, z: float) -> int:
	return bb[cj_of(z) * W + ci_of(x)]

func is_foreign(x: float, z: float) -> bool:
	var b := braw(x, z)
	return b == SALVAJES or b == ABISMO

func in_bounds(x: float, z: float) -> bool:
	return x >= MIN_X and x <= MAX_X and z >= MIN_Z and z <= MAX_Z

# nombre del territorio extranjero a menos de r metros ("" si no hay)
func foreign_near(x: float, z: float, r: float) -> String:
	for k in 8:
		var a := TAU * k / 8.0
		for f in [0.5, 1.0]:
			var qx: float = x + cos(a) * r * f
			var qz: float = z + sin(a) * r * f
			if is_foreign(qx, qz):
				return biome_name(qx, qz)
	return ""

func near_foreign(x: float, z: float, r: float) -> bool:
	return foreign_near(x, z, r) != ""

func biome_name(x: float, z: float) -> String:
	return BIOME_NAMES.get(braw(x, z), "")

# franja de nivel del plano -> índice de Data.TIERS (0 = Nv 1–15 … 4 = Nv 61–75)
func zone_tier(x: float, z: float) -> int:
	var t: int = tb[cj_of(z) * W + ci_of(x)]
	return clampi(t - 3, 0, 4)

# región política (zonas.png): 1 Corazón del Imperio · 2 Frente del Abismo · 3 Frente de los Volcanes (0 = mar o afuera)
const REGION_NAMES = {1: "Corazón del Imperio", 2: "Frente del Abismo", 3: "Frente de los Volcanes"}
func region_at(x: float, z: float) -> int:
	return zb[cj_of(z) * W + ci_of(x)]

# bioma del juego (como las regiones de Hyrule): define flora, vetas y decoración
static func biome_at(x: float, z: float) -> String:
	if inst == null:
		return "pradera"
	return GAME_BIOME.get(inst.braw(x, z), "pradera")

# ----------------------------------------------------------------- caminos (provisorios)
static func seg_dist(p: Vector2, a: Vector2, b: Vector2) -> float:
	var ab := b - a
	var t: float = clamp((p - a).dot(ab) / max(0.0001, ab.length_squared()), 0.0, 1.0)
	return p.distance_to(a + ab * t)

static func poly_dist(p: Vector2, pts: Array) -> float:
	var d := INF
	for i in pts.size() - 1:
		d = min(d, seg_dist(p, pts[i], pts[i + 1]))
	return d

# distancia (m) al camino más cercano y al centro del río más cercano; vienen horneadas cada 4 m
func road_dist(p: Vector2) -> float:
	return rd[cj_of(p.y) * W + ci_of(p.x)]

func river_dist(p: Vector2) -> float:
	return rv[cj_of(p.y) * W + ci_of(p.x)]

# ángulos (como atan2(x, z)) por donde los caminos cruzan un círculo: ahí van las puertas de una muralla
static func road_exits(center: Vector2, r: float) -> Array:
	var out := []
	for road in ROADS:
		for i in road.size() - 1:
			var a: Vector2 = road[i] - center
			var b: Vector2 = road[i + 1] - center
			if (a.length() - r) * (b.length() - r) > 0.0:
				continue
			var t: float = (r - a.length()) / max(0.001, b.length() - a.length())
			var q: Vector2 = a.lerp(b, clamp(t, 0.0, 1.0))
			out.append(atan2(q.x, q.y))
	return out

# ----------------------------------------------------------------- dónde poner árboles
func tree_density(x: float, z: float) -> float:
	var h := height(x, z)
	if h < 1.2 or h > 95.0 or slope(x, z) > 0.9:
		return 0.0
	if road_dist(Vector2(x, z)) < 6.0 or river_dist(Vector2(x, z)) < 12.0:
		return 0.0
	var clumps: float = clamp(noise2.get_noise_2d(x * 0.6, z * 0.6) * 1.5 + 0.2, 0.0, 1.0)
	match braw(x, z):
		PRADERA:
			return 0.03 + clumps * 0.14
		BOSQUE:
			return 0.5 + clumps * 0.4
		TAIGA:
			return 0.32 + clumps * 0.35
		HUMEDAL:
			return 0.01 + clumps * 0.04
		SALVAJES:
			return 0.25 + clumps * 0.3
	return 0.0                       # tundra, glaciar, desierto, Cañadón y Abismo: sin árboles

# ----------------------------------------------------------------- malla por pedazos
func setup_render(p: Node3D, m: Material, wm: Material) -> void:
	parent = p
	mat = m
	water_mat = wm
	horizon = make_horizon()
	parent.add_child(horizon)

func lod_for(d: float) -> int:
	if d < 190.0:
		return 1
	if d < 380.0:
		return 2
	if d < VIEW_R:
		return 4
	return 0

# arma o saca pedazos alrededor de (x, z); sin force, con un tope de tiempo por cuadro
func stream(x: float, z: float, budget_usec := 3000, force := false) -> void:
	# solo se recalcula si la cámara se movió unos metros o quedó trabajo pendiente
	var spot := Vector2i(int(floor(x / 16.0)), int(floor(z / 16.0)))
	if not force and spot == last_spot and not pending:
		return
	last_spot = spot
	pending = false
	var t0 := Time.get_ticks_usec()
	var cx := int(floor((x - X0) / CHUNK_M))
	var cz := int(floor((z - Z0) / CHUNK_M))
	var rr := int(ceil(VIEW_R / CHUNK_M)) + 1
	var want := []
	for j in range(cz - rr, cz + rr + 1):
		for i in range(cx - rr, cx + rr + 1):
			if i < 0 or j < 0 or i >= NCX or j >= NCZ:
				continue
			var c := Vector2(X0 + (i + 0.5) * CHUNK_M, Z0 + (j + 0.5) * CHUNK_M)
			var d: float = max(0.0, Vector2(x, z).distance_to(c) - CHUNK_M * 0.6)
			var lod := lod_for(d)
			if lod > 0:
				want.append([d, Vector2i(i, j), lod])
	want.sort_custom(func(a, b): return a[0] < b[0])
	var keep := {}
	for w in want:
		keep[w[1]] = true
		var ch = chunks.get(w[1])
		if ch != null and ch.lod == w[2]:
			continue
		if not force and Time.get_ticks_usec() - t0 > budget_usec:
			pending = true
			continue
		var mi := make_chunk(w[1].x, w[1].y, w[2])
		parent.add_child(mi)
		if ch != null:
			ch.node.queue_free()
		chunks[w[1]] = {"node": mi, "lod": w[2]}
	for k in chunks.keys():
		if not keep.has(k):
			chunks[k].node.queue_free()
			chunks.erase(k)

func axis(a: int, b: int, s: int) -> PackedInt32Array:
	var out := PackedInt32Array()
	var i := a
	while i < b:
		out.append(i)
		i += s
	out.append(b)
	return out

# malla de una grilla de celdas, con un faldón en el borde que tapa las grietas entre pedazos con distinto detalle
func grid_mesh(xs: PackedInt32Array, zs: PackedInt32Array, s: int, drop: float, sink: float) -> ArrayMesh:
	var nx := xs.size()
	var nz := zs.size()
	var verts := PackedVector3Array()
	var norms := PackedVector3Array()
	var cols := PackedColorArray()
	var idx := PackedInt32Array()
	verts.resize(nx * nz)
	norms.resize(nx * nz)
	cols.resize(nx * nz)
	var hs := s >> 1
	var v := 0
	for gj in zs:
		var j0 := maxi(gj - s, 0)
		var j1 := mini(gj + s, HN - 1)
		var dzs := (j1 - j0) * RES
		for gi in xs:
			var k := gj * W + gi
			var h := hf[k]
			if sink > 0.0:                 # horizonte: un poco más bajo que la malla fina para no taparla
				var low: float = min(h, min(min(hf[gj * W + maxi(gi - hs, 0)], hf[gj * W + mini(gi + hs, W - 1)]), min(hf[maxi(gj - hs, 0) * W + gi], hf[mini(gj + hs, HN - 1) * W + gi]))) - sink
				h = max(low, 0.15) if h > 0.3 else low      # la tierra baja no se hunde bajo el agua

			var i0 := maxi(gi - s, 0)
			var i1 := mini(gi + s, W - 1)
			var dx := (hf[gj * W + i1] - hf[gj * W + i0]) / ((i1 - i0) * RES)
			var dz := (hf[j1 * W + gi] - hf[j0 * W + gi]) / dzs
			verts[v] = Vector3(X0 + gi * RES, h, Z0 + gj * RES)
			norms[v] = Vector3(-dx, 1.0, -dz).normalized()
			cols[v] = Color8(cb[k * 3], cb[k * 3 + 1], cb[k * 3 + 2])
			v += 1
	for jj in nz - 1:
		for ii in nx - 1:
			var a := jj * nx + ii
			var b := a + 1
			var c := a + nx
			var d := c + 1
			idx.append_array([a, b, c, b, d, c])
	var edges := [[], [], [], []]
	for ii in nx:
		edges[0].append(ii)
		edges[1].append((nz - 1) * nx + ii)
	for jj in nz:
		edges[2].append(jj * nx)
		edges[3].append(jj * nx + nx - 1)
	for e in edges:
		for k in e.size() - 1:
			var a: int = e[k]
			var b: int = e[k + 1]
			var a2 := verts.size()
			var b2 := a2 + 1
			verts.append(verts[a] - Vector3(0, drop, 0))
			verts.append(verts[b] - Vector3(0, drop, 0))
			norms.append(norms[a])
			norms.append(norms[b])
			cols.append(cols[a])
			cols.append(cols[b])
			idx.append_array([a, b, b2, a, b2, a2, a, b2, b, a, a2, b2])     # las dos caras
	var arr := []
	arr.resize(Mesh.ARRAY_MAX)
	arr[Mesh.ARRAY_VERTEX] = verts
	arr[Mesh.ARRAY_NORMAL] = norms
	arr[Mesh.ARRAY_COLOR] = cols
	arr[Mesh.ARRAY_INDEX] = idx
	var m := ArrayMesh.new()
	m.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr)
	return m

func make_chunk(ci: int, cj: int, s: int) -> MeshInstance3D:
	var i0 := ci * CHUNK
	var j0 := cj * CHUNK
	var mi := MeshInstance3D.new()
	mi.mesh = grid_mesh(axis(i0, mini(i0 + CHUNK, W - 1), s), axis(j0, mini(j0 + CHUNK, HN - 1), s), s, 1.5 + s * 1.5, 0.0)
	mi.material_override = mat
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON if s == 1 else GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var water := river_water(i0, j0, s)
	if water:
		mi.add_child(water)
	return mi

# superficie del agua de los ríos en un pedazo: una sola malla continua (los vértices se comparten,
# así no quedan cortes entre celdas ni entre pedazos), a la altura del río en cada punto
func river_water(i0: int, j0: int, s: int) -> MeshInstance3D:
	var xs := axis(i0, mini(i0 + CHUNK, W - 1), s)
	var zs := axis(j0, mini(j0 + CHUNK, HN - 1), s)
	var nx := xs.size()
	var nz := zs.size()
	var lev := PackedFloat32Array()
	lev.resize(nx * nz)
	var any := false
	for jj in nz:
		for ii in nx:
			var i: int = xs[ii]
			var j: int = zs[jj]
			var lv: float = wl[j * W + i]
			if lv <= 0.05:                 # en la orilla, el agua toma la altura del río de al lado
				for dj in [-1, 0, 1]:
					for di in [-1, 0, 1]:
						lv = max(lv, wl[clampi(j + dj * s, 0, HN - 1) * W + clampi(i + di * s, 0, W - 1)])
			lev[jj * nx + ii] = lv
			if lv > 0.05:
				any = true
	if not any:
		return null
	var verts := PackedVector3Array()
	var idx := PackedInt32Array()
	var vid := PackedInt32Array()
	vid.resize(nx * nz)
	vid.fill(-1)
	for jj in nz - 1:
		for ii in nx - 1:
			var a := jj * nx + ii
			var corners := [a, a + 1, a + nx, a + nx + 1]
			var wet := false
			for c in corners:
				if wl[zs[c / nx] * W + xs[c % nx]] > 0.05:
					wet = true
			if not wet:
				continue
			for c in corners:
				if vid[c] < 0:
					vid[c] = verts.size()
					verts.append(Vector3(X0 + xs[c % nx] * RES, lev[c], Z0 + zs[c / nx] * RES))
			idx.append_array([vid[a], vid[a + 1], vid[a + nx], vid[a + 1], vid[a + nx + 1], vid[a + nx]])
	if idx.is_empty():
		return null
	var norms := PackedVector3Array()
	norms.resize(verts.size())
	norms.fill(Vector3.UP)
	var arr := []
	arr.resize(Mesh.ARRAY_MAX)
	arr[Mesh.ARRAY_VERTEX] = verts
	arr[Mesh.ARRAY_NORMAL] = norms
	arr[Mesh.ARRAY_INDEX] = idx
	var m := ArrayMesh.new()
	m.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr)
	var mi := MeshInstance3D.new()
	mi.mesh = m
	mi.material_override = water_mat
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	return mi

# relieve grueso de todo el reino (cada 64 m) para ver las montañas a lo lejos
func make_horizon() -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	mi.mesh = grid_mesh(axis(0, W - 1, 16), axis(0, HN - 1, 16), 16, 40.0, 4.0)
	mi.material_override = mat
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	return mi

# ----------------------------------------------------------------- minimapa
func minimap_image(px_w: int) -> Image:
	var px_h := int(round(px_w * float(HN) / float(W)))
	var img := Image.create_from_data(W, HN, false, Image.FORMAT_RGB8, cb)
	img.resize(px_w, px_h, Image.INTERPOLATE_BILINEAR)
	for y in px_h:
		for x in px_w:
			var wx := X0 + (x + 0.5) / px_w * SIZE_X
			var wz := Z0 + (y + 0.5) / px_h * SIZE_Z
			if height(wx, wz) < WATER:
				img.set_pixel(x, y, Color("#3a7cc4"))
			elif is_foreign(wx, wz):
				img.set_pixel(x, y, img.get_pixel(x, y).darkened(0.45))
	return img
