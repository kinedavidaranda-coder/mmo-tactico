# Convierte los dibujos de ríos y caminos del plano (máscaras en blanco y negro) en líneas:
# limpia, une los trazos punteados, afina a un píxel de ancho, recorre el dibujo y simplifica.
# Lo usa herramientas/generar_imperio.gd.
extends RefCounted

const N8 = [Vector2i(0, -1), Vector2i(1, -1), Vector2i(1, 0), Vector2i(1, 1), Vector2i(0, 1), Vector2i(-1, 1), Vector2i(-1, 0), Vector2i(-1, -1)]

var pw := 0
var ph := 0

func _init(w: int, h: int) -> void:
	pw = w
	ph = h

# 1 donde el píxel es blanco
func mask_from(px: PackedByteArray) -> PackedByteArray:
	var m := PackedByteArray()
	m.resize(pw * ph)
	for k in pw * ph:
		m[k] = 1 if px[k] > 127 else 0
	return m

func pixels(m: PackedByteArray) -> PackedInt32Array:
	var out := PackedInt32Array()
	for y in range(1, ph - 1):
		for x in range(1, pw - 1):
			if m[y * pw + x] != 0:
				out.append(y * pw + x)
	return out

# saca lo que cae en el mar o en territorio extranjero (o a menos de r píxeles): bordes y textos del mapa
func remove_outside(m: PackedByteArray, bpx: PackedByteArray, r: int) -> PackedByteArray:
	for k in pixels(m):
		var x := k % pw
		var y := k / pw
		var bad := false
		for dy in range(-r, r + 1):
			for dx in range(-r, r + 1):
				var b: int = bpx[clampi(y + dy, 0, ph - 1) * pw + clampi(x + dx, 0, pw - 1)]
				if b <= 1:
					bad = true
		if bad:
			m[k] = 0
	return m

# engorda el dibujo r píxeles (une los trazos punteados)
func dilate(m: PackedByteArray, r: int) -> PackedByteArray:
	var out := m.duplicate()
	for k in pixels(m):
		var x := k % pw
		var y := k / pw
		for dy in range(-r, r + 1):
			for dx in range(-r, r + 1):
				var xx := x + dx
				var yy := y + dy
				if xx > 0 and yy > 0 and xx < pw - 1 and yy < ph - 1:
					out[yy * pw + xx] = 1
	return out

# borra manchas sueltas de menos de min_area píxeles
func drop_small(m: PackedByteArray, min_area: int) -> PackedByteArray:
	var seen := PackedByteArray()
	seen.resize(pw * ph)
	for k in pixels(m):
		if seen[k] != 0:
			continue
		var comp := PackedInt32Array([k])
		seen[k] = 1
		var i := 0
		while i < comp.size():
			var c := comp[i]
			i += 1
			for d in N8:
				var q: int = c + d.y * pw + d.x
				if m[q] != 0 and seen[q] == 0:
					seen[q] = 1
					comp.append(q)
		if comp.size() < min_area:
			for c in comp:
				m[c] = 0
	return m

# afinado de Zhang-Suen: deja líneas de un píxel de ancho
func thin(m: PackedByteArray) -> PackedByteArray:
	var pts := pixels(m)
	var changed := true
	while changed:
		changed = false
		for step in 2:
			var del := PackedInt32Array()
			for k in pts:
				if m[k] == 0:
					continue
				var p := []
				for d in N8:
					p.append(m[k + d.y * pw + d.x])
				var b: int = p[0] + p[1] + p[2] + p[3] + p[4] + p[5] + p[6] + p[7]
				if b < 2 or b > 6:
					continue
				var a := 0
				for i in 8:
					if p[i] == 0 and p[(i + 1) % 8] == 1:
						a += 1
				if a != 1:
					continue
				if step == 0 and (p[0] * p[2] * p[4] != 0 or p[2] * p[4] * p[6] != 0):
					continue
				if step == 1 and (p[0] * p[2] * p[6] != 0 or p[0] * p[4] * p[6] != 0):
					continue
				del.append(k)
			for k in del:
				m[k] = 0
			if not del.is_empty():
				changed = true
		var keep := PackedInt32Array()
		for k in pts:
			if m[k] != 0:
				keep.append(k)
		pts = keep
	return m

# vecinos sin esquinas dobles: un diagonal cuenta solo si no hay un vecino recto que ya los una
func nbrs(m: PackedByteArray, k: int) -> PackedInt32Array:
	var out := PackedInt32Array()
	for i in 8:
		var d: Vector2i = N8[i]
		var q: int = k + d.y * pw + d.x
		if m[q] == 0:
			continue
		if d.x != 0 and d.y != 0:
			if m[k + d.x] != 0 or m[k + d.y * pw] != 0:
				continue
		out.append(q)
	return out

# recorre las líneas afinadas y devuelve tramos (listas de píxeles) entre puntas y cruces
func trace(m: PackedByteArray) -> Array:
	var pts := pixels(m)
	var deg := {}
	for k in pts:
		deg[k] = nbrs(m, k).size()
	var used := {}
	var paths := []
	var walk := func(a: int, b: int) -> PackedInt32Array:
		var path := PackedInt32Array([a])
		var prev := a
		var cur := b
		used[Vector2i(mini(a, b), maxi(a, b))] = true
		while true:
			path.append(cur)
			if deg[cur] != 2 or cur == a:
				break
			var nx := -1
			for q in nbrs(m, cur):
				if q != prev:
					nx = q
			if nx < 0:
				break
			var key := Vector2i(mini(cur, nx), maxi(cur, nx))
			if used.has(key):
				break
			used[key] = true
			prev = cur
			cur = nx
		return path
	for k in pts:
		if deg[k] == 2:
			continue
		for q in nbrs(m, k):
			if not used.has(Vector2i(mini(k, q), maxi(k, q))):
				paths.append(walk.call(k, q))
	for k in pts:                          # rulos cerrados, sin puntas
		if deg[k] == 2:
			var nb := nbrs(m, k)
			if not used.has(Vector2i(mini(k, nb[0]), maxi(k, nb[0]))):
				paths.append(walk.call(k, nb[0]))
	return paths

# saca las ramitas cortas que cuelgan de un cruce, une los tramos que quedan seguidos y borra los sueltos cortos
func clean_paths(paths: Array, spur: int, min_len: int) -> Array:
	for pass_i in 3:
		var ends := {}
		for p in paths:
			ends[p[0]] = ends.get(p[0], 0) + 1
			ends[p[-1]] = ends.get(p[-1], 0) + 1
		var out := []
		for p in paths:
			var a: int = ends[p[0]]
			var b: int = ends[p[-1]]
			if p.size() < spur and ((a == 1 and b >= 3) or (b == 1 and a >= 3)):
				continue
			out.append(p)
		paths = merge(out)
	var res := []
	for p in paths:
		if p.size() >= min_len:
			res.append(p)
	return res

func merge(paths: Array) -> Array:
	var changed := true
	while changed:
		changed = false
		var ends := {}
		for i in paths.size():
			for e in [paths[i][0], paths[i][-1]]:
				if not ends.has(e):
					ends[e] = []
				ends[e].append(i)
		for e in ends:
			var ids: Array = ends[e]
			if ids.size() != 2 or ids[0] == ids[1]:
				continue
			var a: PackedInt32Array = paths[ids[0]]
			var b: PackedInt32Array = paths[ids[1]]
			if a[-1] != e:
				a.reverse()
			if b[0] != e:
				b.reverse()
			var j := a.duplicate()
			j.append_array(b.slice(1))
			var keep := []
			for i in paths.size():
				if i != ids[0] and i != ids[1]:
					keep.append(paths[i])
			keep.append(j)
			paths = keep
			changed = true
			break
	return paths

# puntos donde se juntan tres tramos o más (cruces de caminos)
func junctions(paths: Array) -> Array:
	var ends := {}
	for p in paths:
		for e in [p[0], p[-1]]:
			ends[e] = ends.get(e, 0) + 1
	var out := []
	for e in ends:
		if ends[e] >= 3:
			out.append(e)
	return out

# píxeles -> puntos (en píxeles del plano, centro del píxel), simplificados (Ramer-Douglas-Peucker)
func to_points(path: PackedInt32Array, eps: float) -> PackedVector2Array:
	var pts := PackedVector2Array()
	for k in path:
		pts.append(Vector2(k % pw + 0.5, k / pw + 0.5))
	return rdp(pts, eps)

func rdp(pts: PackedVector2Array, eps: float) -> PackedVector2Array:
	if pts.size() < 3:
		return pts
	var a := pts[0]
	var b := pts[-1]
	var best := -1.0
	var bi := 0
	for i in range(1, pts.size() - 1):
		var d := Geometry2D.get_closest_point_to_segment(pts[i], a, b).distance_to(pts[i])
		if d > best:
			best = d
			bi = i
	if best <= eps:
		return PackedVector2Array([a, b])
	var left := rdp(pts.slice(0, bi + 1), eps)
	var right := rdp(pts.slice(bi), eps)
	left.resize(left.size() - 1)
	left.append_array(right)
	return left
