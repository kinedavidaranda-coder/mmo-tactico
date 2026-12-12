# Genera el terreno del Imperio de la Luz a partir del plano de David (diseño/imperio/).
# Hornea, cada 4 m, la altura, el color del suelo, el bioma y la franja de nivel, y los guarda
# en assets/imperio/mundo.bin. El juego solo lee ese archivo, así arranca rápido.
#
# Uso, desde la carpeta del proyecto (tarda alrededor de un minuto):
#   godot --headless --path . -s herramientas/generar_imperio.gd
# Opcional: -- --vista C:/ruta/vista.png  guarda una imagen del resultado para revisarlo.
#
# Volvé a correrlo si cambian los mapas del plano o las reglas de relieve de acá abajo.
extends SceneTree

const Terrain = preload("res://scripts/terrain.gd")
const Trazados = preload("res://herramientas/trazados.gd")
const PLANO := "res://diseño/imperio/"
const W := Terrain.W
const HN := Terrain.HN

# bioma del plano (con el Cañadón y el Abismo separados) -> [altura base, ondulación, crestas]
const RELIEVE = {
	0: [2.0, 1.0, 0.0],       # mar (solo cuenta para suavizar la costa)
	1: [16.0, 10.0, 10.0],    # Tierras Salvajes (extranjero)
	2: [10.0, 6.0, 14.0],     # Abismo (extranjero)
	3: [5.0, 3.0, 0.0],       # pradera
	4: [10.0, 7.0, 0.0],      # bosque templado
	5: [22.0, 10.0, 6.0],     # taiga
	6: [34.0, 8.0, 20.0],     # tundra
	7: [58.0, 10.0, 30.0],    # glaciar
	8: [8.0, 2.0, 0.0],       # desierto (las dunas van aparte)
	9: [1.3, 0.7, 0.0],       # humedal
	10: [24.0, 4.0, 0.0],     # roca del Cañadón (las mesetas van aparte)
}
const COLOR_BIOMA = {
	0: Color("#cdbd92"), 1: Color("#55663f"), 2: Color("#4a4452"), 3: Color("#6aa84f"), 4: Color("#3f6b36"),
	5: Color("#4a6440"), 6: Color("#9a9478"), 7: Color("#eef2f6"), 8: Color("#e3cf98"), 9: Color("#5f7d48"), 10: Color("#c08a58"),
}
const CANADON_PX := Vector2(300, 465)       # centro del Cañadón en el plano
const CANADON_R := 165.0
const CIUDADES = {"Lumen": 52.0, "Sapientia": 46.0}   # radio de la meseta plana (igual que CITIES en main.gd)
const PUEBLO_R := 30.0                                 # radio de la meseta de cada pueblo (igual que TOWN_R en main.gd)

var noise := FastNoiseLite.new()
var noise2 := FastNoiseLite.new()
var ridge := FastNoiseLite.new()

func _initialize() -> void:
	var t0 := Time.get_ticks_msec()
	noise.seed = 11
	noise.frequency = 0.004
	noise.fractal_octaves = 4
	noise2.seed = 23
	noise2.frequency = 0.02
	noise2.fractal_octaves = 2
	ridge.seed = 37
	ridge.frequency = 0.0035
	ridge.fractal_type = FastNoiseLite.FRACTAL_RIDGED
	ridge.fractal_octaves = 4
	ridge.fractal_gain = 0.4

	var bimg := Image.load_from_file(ProjectSettings.globalize_path(PLANO + "biomas.png"))
	var nimg := Image.load_from_file(ProjectSettings.globalize_path(PLANO + "niveles.png"))
	var pw := bimg.get_width()
	var ph := bimg.get_height()
	# el río dibujado sobre los mapas dejó líneas finas de otro bioma: se borran
	var bpx := clean_lines(bimg.get_data(), pw, ph)      # L8: un byte por píxel
	var npx := clean_lines(nimg.get_data(), pw, ph)
	var n := W * HN

	# 1) bioma y franja de cada celda + canales de relieve sin suavizar
	var bio := PackedByteArray()
	bio.resize(n)
	var tier := PackedByteArray()
	tier.resize(n)
	var land := PackedFloat32Array()
	land.resize(n)
	var base := PackedFloat32Array()
	base.resize(n)
	var amp := PackedFloat32Array()
	amp.resize(n)
	var crest := PackedFloat32Array()
	crest.resize(n)
	var dune := PackedFloat32Array()
	dune.resize(n)
	var mesa := PackedFloat32Array()
	mesa.resize(n)
	var col := PackedFloat32Array()
	col.resize(n * 3)
	for j in HN:
		var py: int = clampi(int(j * Terrain.RES / Terrain.MPP), 0, ph - 1)
		for i in W:
			var px: int = clampi(int(i * Terrain.RES / Terrain.MPP), 0, pw - 1)
			var b: int = bpx[py * pw + px]
			if b == 6 and Vector2(px, py).distance_to(CANADON_PX) < CANADON_R:
				b = 10
			elif b == 1 and py >= 600:
				b = 2
			var t: int = npx[py * pw + px]
			var k := j * W + i
			bio[k] = b
			tier[k] = t
			var rl: Array = RELIEVE.get(b, RELIEVE[3])
			land[k] = 0.0 if b == 0 else 1.0
			base[k] = rl[0] + (22.0 if t == 7 else 0.0)
			amp[k] = rl[1]
			crest[k] = rl[2] + (35.0 if t == 7 else 0.0)
			dune[k] = 1.0 if b == 8 else 0.0
			mesa[k] = 1.0 if b == 10 else 0.0
			var c: Color = COLOR_BIOMA.get(b, COLOR_BIOMA[3])
			col[k * 3] = c.r
			col[k * 3 + 1] = c.g
			col[k * 3 + 2] = c.b
	print("bioma leído: %d ms" % (Time.get_ticks_msec() - t0))

	# 2) suavizado (transiciones suaves entre biomas)
	var land_f := blur(land, 2)        # costa (~16 m)
	var land_w := blur(land, 4)        # caída de la costa (~64 m)
	base = blur(base, 5)
	amp = blur(amp, 4)
	crest = blur(crest, 4)
	dune = blur(dune, 4)
	mesa = blur(mesa, 3)
	col = blur(col, 2, Image.FORMAT_RGBF)
	print("suavizado: %d ms" % (Time.get_ticks_msec() - t0))

	# 3) altura
	var hts := PackedFloat32Array()
	hts.resize(n)
	for j in HN:
		var z := Terrain.Z0 + j * Terrain.RES
		for i in W:
			var x := Terrain.X0 + i * Terrain.RES
			var k := j * W + i
			var nn := noise.get_noise_2d(x, z)
			var n2 := noise2.get_noise_2d(x, z)
			var h: float = base[k] + amp[k] * nn + n2 * 0.8
			if crest[k] > 0.05:
				h += crest[k] * (ridge.get_noise_2d(x, z) + 1.0) * 0.5
			if dune[k] > 0.01:
				h += dune[k] * (sin(x * 0.045 + nn * 3.0) * 0.5 + 0.5) * 5.0
			if mesa[k] > 0.01:
				var step: float = 16.0 + floor((noise.get_noise_2d(x * 1.3, z * 1.3) + 1.0) * 3.0) * 7.0
				h = lerp(h, step + n2, clamp(mesa[k], 0.0, 1.0) * 0.85)
			var is_land: bool = land_f[k] + n2 * 0.06 >= 0.5
			if is_land:
				var kk: float = smoothstep(0.5, 0.92, land_w[k])
				h = lerp(0.9 + n2 * 0.3, h, kk)
				if not (bio[k] == 9 and land_w[k] > 0.8):     # en el humedal quedan charcos
					h = max(h, 0.35)
				if bio[k] == 0:
					bio[k] = nearest_land(bpx, pw, ph, i, j)
				if tier[k] == 0:
					tier[k] = nearest_tier(npx, pw, ph, i, j)
			else:
				var ks: float = smoothstep(0.5, 0.08, land_w[k])
				h = min(lerp(-0.5, -18.0 + nn * 3.0, ks), -0.3)
				bio[k] = 0
				tier[k] = 0
			hts[k] = h
	print("altura: %d ms" % (Time.get_ticks_msec() - t0))

	# 4) mesetas planas para las ciudades y los pueblos
	var lug = JSON.parse_string(FileAccess.get_file_as_string(PLANO + "lugares.json"))
	for c in lug.ciudades + lug.pueblos:
		var R: float = CIUDADES.get(c.nombre, PUEBLO_R)
		var cx: float = (float(c.px[0]) - Terrain.ORIGIN_X) * Terrain.MPP
		var cz: float = (float(c.px[1]) - Terrain.ORIGIN_Z) * Terrain.MPP
		var ci := int(round((cx - Terrain.X0) / Terrain.RES))
		var cj := int(round((cz - Terrain.Z0) / Terrain.RES))
		var rc := int(ceil((R + 45.0) / Terrain.RES))
		var sum := 0.0
		var cnt := 0
		for j in range(cj - rc, cj + rc + 1):
			for i in range(ci - rc, ci + rc + 1):
				var k := j * W + i
				if hts[k] > 0.0 and Vector2(i - ci, j - cj).length() * Terrain.RES < R:
					sum += hts[k]
					cnt += 1
		var hc: float = max(2.5, sum / max(1, cnt))
		for j in range(cj - rc, cj + rc + 1):
			for i in range(ci - rc, ci + rc + 1):
				var k := j * W + i
				var d := Vector2(i - ci, j - cj).length() * Terrain.RES
				if hts[k] > 0.0 and d < R + 45.0:
					hts[k] = lerp(hts[k], hc, smoothstep(R + 45.0, R, d))
		print("meseta de %s a %.1f m" % [c.nombre, hc])

	# 4b) ríos y caminos (parte 2): del dibujo a líneas, cauces con el agua a su altura,
	#     caminos aplanados y puentes donde un camino cruza un río
	var tz = Trazados.new(pw, ph)
	var rorig: PackedByteArray = tz.mask_from(Image.load_from_file(ProjectSettings.globalize_path(PLANO + "rios.png")).get_data())
	var rmask: PackedByteArray = tz.dilate(rorig, 1)
	rmask = tz.drop_small(rmask, 12)
	rmask = tz.thin(rmask)
	var rpaths: Array = tz.clean_paths(tz.trace(rmask), 6, 5)
	var cmask: PackedByteArray = tz.mask_from(Image.load_from_file(ProjectSettings.globalize_path(PLANO + "caminos.png")).get_data())
	cmask = tz.remove_outside(cmask, bpx, 2)  # el borde con el Abismo y los textos del mapa caen afuera
	cmask = tz.dilate(cmask, 3)               # une los trazos punteados
	cmask = tz.drop_small(cmask, 150)
	cmask = tz.thin(cmask)
	var cpaths: Array = tz.clean_paths(tz.trace(cmask), 14, 12)
	var cjun: Array = tz.junctions(cpaths)
	print("trazados: %d tramos de río, %d de camino, %d cruces · %d ms" % [rpaths.size(), cpaths.size(), cjun.size(), Time.get_ticks_msec() - t0])

	var rdist := PackedFloat32Array()
	rdist.resize(n)
	rdist.fill(1.0e6)
	var rhw := PackedFloat32Array()
	rhw.resize(n)
	var rlev := PackedFloat32Array()
	rlev.resize(n)
	var cdist := PackedFloat32Array()
	cdist.resize(n)
	cdist.fill(1.0e6)
	# ríos: ancho según el grosor del dibujo, y el agua baja siempre hacia la desembocadura
	var rivers := []
	for p in rpaths:
		var thick := 0.0
		var cnt := 0
		for s in range(0, p.size(), 3):
			var x: int = p[s] % pw
			var y: int = p[s] / pw
			for dy in range(-2, 3):
				for dx in range(-2, 3):
					thick += rorig[clampi(y + dy, 0, ph - 1) * pw + clampi(x + dx, 0, pw - 1)]
			cnt += 1
		var hw: float = clamp(thick / max(1, cnt) / 5.0 * Terrain.MPP * 0.5 + 2.0, 3.0, 9.0)
		var pts: PackedVector2Array = px_to_world(tz.to_points(p, 0.8))
		var gs := PackedFloat32Array()
		for q in pts:
			gs.append(avg_h(hts, q, 3))
		if gs[0] < gs[-1]:
			pts.reverse()
			gs.reverse()
		var lev := PackedFloat32Array()
		var cur := INF
		for g in gs:
			cur = min(cur, g - 1.2)
			lev.append(max(cur, 0.0))
		rivers.append({"pts": pts, "lev": lev, "hw": hw})
		for i in pts.size() - 1:
			for u in raster_seg(pts[i], pts[i + 1], hw + 12.0, rdist):
				var k: int = u[0]
				rdist[k] = u[1]
				rhw[k] = hw
				rlev[k] = lerp(lev[i], lev[i + 1], u[2])
	var roads := []
	for p in cpaths:
		var pts: PackedVector2Array = px_to_world(tz.to_points(p, 1.0))
		roads.append(pts)
		for i in pts.size() - 1:
			for u in raster_seg(pts[i], pts[i + 1], 10.0, cdist):
				cdist[u[0]] = u[1]
	# tallar los cauces
	var wl := PackedFloat32Array()
	wl.resize(n)
	for k in n:
		var d: float = rdist[k]
		if d > 40.0:
			continue
		var hw: float = rhw[k]
		var lv: float = rlev[k]
		if d < hw + 12.0 and hts[k] > 0.0:
			if d < hw:
				hts[k] = min(hts[k], lerp(lv - 1.1, lv - 0.2, smoothstep(hw * 0.4, hw, d)))
			else:
				hts[k] = min(hts[k], lerp(lv + 0.3, hts[k], smoothstep(hw, hw + 12.0, d)))
		if d < hw + 2.0 and lv > 0.05:
			wl[k] = lv
	# aplanar los caminos (menos donde cruzan un río: ahí va el puente)
	var smooth_h := blur(hts, 3)
	for k in n:
		var d: float = cdist[k]
		if d > 8.0 or hts[k] < 0.3 or rdist[k] < rhw[k] + 4.0:
			continue
		hts[k] = lerp(hts[k], max(smooth_h[k], 0.4), smoothstep(8.0, 3.0, d) * 0.85)
	# puentes: donde un tramo de camino cruza un tramo de río
	var bridges := []
	for rd in roads:
		for i in rd.size() - 1:
			for rv in rivers:
				var rp: PackedVector2Array = rv.pts
				for j in rp.size() - 1:
					var q = Geometry2D.segment_intersects_segment(rd[i], rd[i + 1], rp[j], rp[j + 1])
					if q == null:
						continue
					# donde el camino va casi paralelo al río (en el plano corren pegados) no hay cruce de verdad
					if abs((rd[i + 1] - rd[i]).normalized().dot((rp[j + 1] - rp[j]).normalized())) > 0.8:
						continue
					var dup := false
					for b in bridges:
						if Vector2(b.x, b.z).distance_to(q) < 25.0:
							dup = true
					if dup:
						continue
					var t: float = (q - rp[j]).length() / max(0.01, (rp[j + 1] - rp[j]).length())
					var dir: Vector2 = (rd[i + 1] - rd[i]).normalized()
					bridges.append({"x": snapped(q.x, 0.1), "z": snapped(q.y, 0.1), "dx": snapped(dir.x, 0.001), "dz": snapped(dir.y, 0.001),
						"ancho_rio": snapped(rv.hw, 0.1), "nivel": snapped(lerp(rv.lev[j], rv.lev[j + 1], t), 0.01)})
	print("ríos tallados, caminos aplanados, %d puentes · %d ms" % [bridges.size(), Time.get_ticks_msec() - t0])

	# 5) color del suelo: el del bioma + roca en pendientes, nieve arriba, arena en la orilla
	var rgb := PackedByteArray()
	rgb.resize(n * 3)
	var rock := Color("#6f6656")
	var rock2 := Color("#857a66")
	var sand := Color("#d8c9a0")
	var snow := Color("#eef2f6")
	var hmin := INF
	var hmax := -INF
	for j in HN:
		var z := Terrain.Z0 + j * Terrain.RES
		var j0 := maxi(j - 1, 0)
		var j1 := mini(j + 1, HN - 1)
		for i in W:
			var x := Terrain.X0 + i * Terrain.RES
			var k := j * W + i
			var h: float = hts[k]
			hmin = min(hmin, h)
			hmax = max(hmax, h)
			var i0 := maxi(i - 1, 0)
			var i1 := mini(i + 1, W - 1)
			var dx: float = (hts[j * W + i1] - hts[j * W + i0]) / ((i1 - i0) * Terrain.RES)
			var dz: float = (hts[j1 * W + i] - hts[j0 * W + i]) / ((j1 - j0) * Terrain.RES)
			var s := Vector2(dx, dz).length()
			var v := noise2.get_noise_2d(x * 2.0, z * 2.0) * 0.5 + 0.5
			var c := Color(col[k * 3], col[k * 3 + 1], col[k * 3 + 2])
			c = c * (0.9 + 0.2 * v)
			var b: int = bio[k]
			if b == 0:
				c = sand.lerp(Color("#3e5f66"), smoothstep(-0.5, -10.0, h))     # fondo del mar
			elif rdist[k] < rhw[k]:
				c = c.lerp(Color("#6e6a50").lerp(Color("#7d7660"), v), 0.75)     # lecho del río
			elif cdist[k] < 3.6:
				c = c.lerp(Color("#b99b6b").lerp(Color("#a8875a"), v), smoothstep(3.6, 1.8, cdist[k]) * 0.9)   # camino de tierra
			else:
				c = c.lerp(rock.lerp(rock2, v), smoothstep(0.55, 1.1, s))
				if h > 70.0:
					c = c.lerp(snow, smoothstep(70.0, 85.0, h) * (1.0 - smoothstep(0.9, 1.3, s)))
				if h < 0.0:
					c = c.lerp(Color("#5d5a40"), 0.7)                            # charcos del humedal
				elif h < 1.6 and b != 9 and b != 1 and b != 2:
					c = c.lerp(sand.lerp(Color("#e0cf9c"), v), smoothstep(1.6, 0.5, h))
			rgb[k * 3] = clampi(int(c.r * 255.0), 0, 255)
			rgb[k * 3 + 1] = clampi(int(c.g * 255.0), 0, 255)
			rgb[k * 3 + 2] = clampi(int(c.b * 255.0), 0, 255)
	print("color: %d ms · altura entre %.1f y %.1f m" % [Time.get_ticks_msec() - t0, hmin, hmax])

	# 6) guardar (la altura redondeada a centímetros, así se comprime mejor)
	for k in n:
		hts[k] = round(hts[k] * 100.0) / 100.0
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(Terrain.DATA_PATH.get_base_dir()))
	var f := FileAccess.open_compressed(Terrain.DATA_PATH, FileAccess.WRITE, FileAccess.COMPRESSION_ZSTD)
	# distancia (en metros, hasta 255) al camino y al centro del río más cercanos
	var rd8 := PackedByteArray()
	rd8.resize(n)
	var rv8 := PackedByteArray()
	rv8.resize(n)
	for k in n:
		rd8[k] = clampi(int(round(cdist[k])), 0, 255)
		rv8[k] = clampi(int(round(rdist[k])), 0, 255)
	# región política de cada celda (zonas.png: Corazón del Imperio y los dos frentes)
	var zimg := Image.load_from_file(ProjectSettings.globalize_path(PLANO + "zonas.png"))
	zimg.convert(Image.FORMAT_L8)
	var zpx := zimg.get_data()
	var zone := PackedByteArray()
	zone.resize(n)
	for j in HN:
		var py: int = clampi(int(j * Terrain.RES / Terrain.MPP), 0, ph - 1)
		for i in W:
			var k := j * W + i
			if bio[k] == 0 or bio[k] == 1 or bio[k] == 2:
				continue
			zone[k] = zpx[py * pw + clampi(int(i * Terrain.RES / Terrain.MPP), 0, pw - 1)]
	f.store_buffer("IMP4".to_ascii_buffer())
	f.store_32(W)
	f.store_32(HN)
	f.store_buffer(hts.to_byte_array())
	f.store_buffer(rgb)
	f.store_buffer(bio)
	f.store_buffer(tier)
	f.store_buffer(rd8)
	f.store_buffer(rv8)
	f.store_buffer(wl.to_byte_array())
	f.store_buffer(zone)
	f.close()
	# las líneas de caminos y ríos, los cruces y los puentes (para viajeros, carteles, puertas y puentes)
	var trz := {"caminos": [], "cruces": [], "rios": [], "puentes": bridges}
	for rd in roads:
		var a := []
		for q in rd:
			a.append([snapped(q.x, 0.1), snapped(q.y, 0.1)])
		trz.caminos.append(a)
	for e in cjun:
		var q: Vector2 = px_to_world(PackedVector2Array([Vector2(e % pw + 0.5, e / pw + 0.5)]))[0]
		trz.cruces.append([snapped(q.x, 0.1), snapped(q.y, 0.1)])
	for rv in rivers:
		var a := []
		for i in rv.pts.size():
			a.append([snapped(rv.pts[i].x, 0.1), snapped(rv.pts[i].y, 0.1), snapped(rv.lev[i], 0.01)])
		trz.rios.append({"ancho": snapped(rv.hw, 0.1), "pts": a})
	var jf := FileAccess.open(Terrain.TRAZADOS_PATH, FileAccess.WRITE)
	jf.store_string(JSON.stringify(trz))
	jf.close()
	# los lugares del plano, con la posición ya en metros del juego ("x", "z"): ciudades, pueblos,
	# mazmorras, torre, santuarios, campamentos, vetas, recursos, jefes y lugares extra
	jf = FileAccess.open(Terrain.LUGARES_PATH, FileAccess.WRITE)
	jf.store_string(JSON.stringify(add_world_pos(lug), " "))
	jf.close()
	print("guardado %s y %s en %d ms" % [Terrain.DATA_PATH, Terrain.TRAZADOS_PATH, Time.get_ticks_msec() - t0])

	var args := OS.get_cmdline_user_args()
	var vi := args.find("--vista")
	if vi >= 0 and vi + 1 < args.size():
		var lines := []
		for rd in roads:
			lines.append([rd, Color("#f2cc60")])
		for rv in rivers:
			lines.append([rv.pts, Color("#5fd3ff")])
		save_preview(args[vi + 1], hts, rgb, lines, bridges)
	quit(0)

# a todo lo que tiene "px" en el plano le agrega "x" y "z" en metros del juego
func add_world_pos(v):
	if v is Dictionary:
		var out := {}
		for k in v:
			out[k] = add_world_pos(v[k])
		if v.has("px") and v.px is Array and v.px.size() == 2:
			out["x"] = snapped((float(v.px[0]) - Terrain.ORIGIN_X) * Terrain.MPP, 0.1)
			out["z"] = snapped((float(v.px[1]) - Terrain.ORIGIN_Z) * Terrain.MPP, 0.1)
		return out
	if v is Array:
		var out := []
		for e in v:
			out.append(add_world_pos(e))
		return out
	return v

# píxeles del plano -> metros del juego (Lumen en 0, 0)
func px_to_world(pts: PackedVector2Array) -> PackedVector2Array:
	var out := PackedVector2Array()
	for p in pts:
		out.append(Vector2((p.x - Terrain.ORIGIN_X) * Terrain.MPP, (p.y - Terrain.ORIGIN_Z) * Terrain.MPP))
	return out

# altura promedio alrededor de un punto (r celdas para cada lado)
func avg_h(hts: PackedFloat32Array, q: Vector2, r: int) -> float:
	var ci := int(round((q.x - Terrain.X0) / Terrain.RES))
	var cj := int(round((q.y - Terrain.Z0) / Terrain.RES))
	var s := 0.0
	var c := 0
	for j in range(cj - r, cj + r + 1):
		for i in range(ci - r, ci + r + 1):
			if i >= 0 and j >= 0 and i < W and j < HN:
				s += hts[j * W + i]
				c += 1
	return s / max(1, c)

# celdas cerca del tramo a-b que quedan más cerca que lo anotado en dist: [celda, distancia, posición en el tramo 0..1]
func raster_seg(a: Vector2, b: Vector2, reach: float, dist: PackedFloat32Array) -> Array:
	var out := []
	var i0 := maxi(0, int(floor((min(a.x, b.x) - reach - Terrain.X0) / Terrain.RES)))
	var i1 := mini(W - 1, int(ceil((max(a.x, b.x) + reach - Terrain.X0) / Terrain.RES)))
	var j0 := maxi(0, int(floor((min(a.y, b.y) - reach - Terrain.Z0) / Terrain.RES)))
	var j1 := mini(HN - 1, int(ceil((max(a.y, b.y) + reach - Terrain.Z0) / Terrain.RES)))
	var ab := b - a
	var l2: float = max(0.0001, ab.length_squared())
	for j in range(j0, j1 + 1):
		for i in range(i0, i1 + 1):
			var p := Vector2(Terrain.X0 + i * Terrain.RES, Terrain.Z0 + j * Terrain.RES)
			var t: float = clamp((p - a).dot(ab) / l2, 0.0, 1.0)
			var d := p.distance_to(a + ab * t)
			var k := j * W + i
			if d < reach and d < dist[k]:
				out.append([k, d, t])
	return out

# suavizado rápido: achica la imagen a la mitad varias veces (promediando) y la vuelve a agrandar
func blur(arr: PackedFloat32Array, levels: int, fmt := Image.FORMAT_RF) -> PackedFloat32Array:
	var img := Image.create_from_data(W, HN, false, fmt, arr.to_byte_array())
	for k in levels:
		img.shrink_x2()
	img.resize(W, HN, Image.INTERPOLATE_CUBIC)
	return img.get_data().to_float32_array()

# un píxel de tierra distinto de sus dos vecinos opuestos (que coinciden entre sí) es parte de
# una línea fina: toma el valor de los vecinos. Se repite con vecinos a 1, 2 y 3 píxeles.
func clean_lines(src: PackedByteArray, pw: int, ph: int) -> PackedByteArray:
	var a := src.duplicate()
	var fixed := 0
	for d in [1, 2, 3]:
		var b := a.duplicate()
		for y in range(d, ph - d):
			for x in range(d, pw - d):
				var k := y * pw + x
				var v: int = a[k]
				if v == 0:
					continue
				var l: int = a[k - d]
				var r: int = a[k + d]
				if l == r and l != v and l != 0:
					b[k] = l
					fixed += 1
					continue
				var u: int = a[k - d * pw]
				var dn: int = a[k + d * pw]
				if u == dn and u != v and u != 0:
					b[k] = u
					fixed += 1
		a = b
	print("líneas finas corregidas: %d píxeles" % fixed)
	return a

func nearest_land(bpx: PackedByteArray, pw: int, ph: int, i: int, j: int) -> int:
	var px: int = int(i * Terrain.RES / Terrain.MPP)
	var py: int = int(j * Terrain.RES / Terrain.MPP)
	for r in range(1, 6):
		for dy in range(-r, r + 1):
			for dx in range(-r, r + 1):
				var x: int = clampi(px + dx, 0, pw - 1)
				var y: int = clampi(py + dy, 0, ph - 1)
				var b: int = bpx[y * pw + x]
				if b != 0:
					if b == 6 and Vector2(x, y).distance_to(CANADON_PX) < CANADON_R:
						return 10
					if b == 1 and y >= 600:
						return 2
					return b
	return 3

func nearest_tier(npx: PackedByteArray, pw: int, ph: int, i: int, j: int) -> int:
	var px: int = int(i * Terrain.RES / Terrain.MPP)
	var py: int = int(j * Terrain.RES / Terrain.MPP)
	for r in range(1, 6):
		for dy in range(-r, r + 1):
			for dx in range(-r, r + 1):
				var t: int = npx[clampi(py + dy, 0, ph - 1) * pw + clampi(px + dx, 0, pw - 1)]
				if t >= 3:
					return t
	return 3

# imagen de control: colores con el mar en azul y sombreado del relieve
func save_preview(path: String, hts: PackedFloat32Array, rgb: PackedByteArray, lines := [], bridges := []) -> void:
	var img := Image.create(W, HN, false, Image.FORMAT_RGB8)
	var light := Vector3(-1, 1.4, -0.8).normalized()
	for j in HN:
		for i in W:
			var k := j * W + i
			var h: float = hts[k]
			var c := Color8(rgb[k * 3], rgb[k * 3 + 1], rgb[k * 3 + 2])
			if h < 0.0:
				c = c.lerp(Color("#2f6fb0"), clamp(0.55 - h * 0.04, 0.0, 0.9))
			else:
				var dx: float = hts[j * W + mini(i + 1, W - 1)] - hts[j * W + maxi(i - 1, 0)]
				var dz: float = hts[mini(j + 1, HN - 1) * W + i] - hts[maxi(j - 1, 0) * W + i]
				var nrm := Vector3(-dx / 8.0, 1.0, -dz / 8.0).normalized()
				c = c * (0.55 + 0.6 * clamp(nrm.dot(light), 0.0, 1.0))
			img.set_pixel(i, j, c)
	var to_px := func(q: Vector2) -> Vector2:
		return Vector2((q.x - Terrain.X0) / Terrain.RES, (q.y - Terrain.Z0) / Terrain.RES)
	for ln in lines:
		var pts: PackedVector2Array = ln[0]
		for i in pts.size() - 1:
			var a: Vector2 = to_px.call(pts[i])
			var b: Vector2 = to_px.call(pts[i + 1])
			var steps := int(a.distance_to(b)) + 1
			for s in steps + 1:
				var q := a.lerp(b, float(s) / steps)
				if q.x >= 0 and q.y >= 0 and q.x < W and q.y < HN:
					img.set_pixel(int(q.x), int(q.y), ln[1])
	for b in bridges:
		var q: Vector2 = to_px.call(Vector2(b.x, b.z))
		for dy in range(-3, 4):
			for dx in range(-3, 4):
				img.set_pixel(clampi(int(q.x) + dx, 0, W - 1), clampi(int(q.y) + dy, 0, HN - 1), Color("#ff4040"))
	img.save_png(path)
	print("vista guardada en ", path)
