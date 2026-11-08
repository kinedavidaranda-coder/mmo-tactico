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

	# 4) mesetas planas para las ciudades
	var lug = JSON.parse_string(FileAccess.get_file_as_string(PLANO + "lugares.json"))
	for c in lug.ciudades:
		if not CIUDADES.has(c.nombre):
			continue
		var R: float = CIUDADES[c.nombre]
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
	f.store_buffer("IMP2".to_ascii_buffer())
	f.store_32(W)
	f.store_32(HN)
	f.store_buffer(hts.to_byte_array())
	f.store_buffer(rgb)
	f.store_buffer(bio)
	f.store_buffer(tier)
	f.close()
	print("guardado %s en %d ms" % [Terrain.DATA_PATH, Time.get_ticks_msec() - t0])

	var args := OS.get_cmdline_user_args()
	var vi := args.find("--vista")
	if vi >= 0 and vi + 1 < args.size():
		save_preview(args[vi + 1], hts, rgb)
	quit(0)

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
func save_preview(path: String, hts: PackedFloat32Array, rgb: PackedByteArray) -> void:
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
	img.save_png(path)
	print("vista guardada en ", path)
