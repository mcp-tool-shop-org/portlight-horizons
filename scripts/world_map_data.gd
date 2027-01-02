class_name WorldMapData
extends RefCounted

# Vast 9x ocean area: 512 x 384 high-res grid @ 48 px/cell = 24,576 x 18,432 world pixels!
# Coastal hops take ~20-35s (~3-5 in-game days); transoceanic expeditions require real provisioning,
# riding Trade Winds & Ocean Currents, and weathering storms/corsairs.
const GRID_W := 512
const GRID_H := 384
const CELL_PX := 48.0
const WORLD_W := float(GRID_W) * CELL_PX # 24,576 px
const WORLD_H := float(GRID_H) * CELL_PX # 18,432 px
const SEA_LEVEL := 0.50

var elev_grid: PackedFloat32Array
var biome_grid: PackedFloat32Array
var shore_grid: PackedFloat32Array
var water_mask: PackedByteArray # 1 = navigable water, 0 = land

var world_image: Image
var world_texture: ImageTexture

var ports: Array[Dictionary] = []
var ships: Array[Dictionary] = []
var routes: Array[Dictionary] = []
var goods: Array[Dictionary] = []
var contracts: Array[Dictionary] = []
var captains: Array[Dictionary] = []
var mates: Array[Dictionary] = []
var discoveries: Array[Dictionary] = []
var current_streams: Array[Dictionary] = [] # Visual & physical flowing ocean currents
var reachable_port_count: int = 0
var reachable_discovery_count: int = 0

# Hand-tuned Age-of-Sail world layout across 5 distinct oceans (u, v in 0..1)
# [u, v, sea_dir_x, sea_dir_y, chart_label_side]
const PORT_LAYOUT := {
	# North Atlantic (NW rugged fjords & rocky coast)
	"stormwall":         [0.088, 0.250,  0.80,  0.60, "B"],
	"ironhaven":         [0.165, 0.135,  0.10,  1.00, "T"],
	"thornport":         [0.220, 0.275,  0.00,  1.00, "B"],
	# Mediterranean (warm inland sea + rocky central Corsair island)
	"silva_bay":         [0.320, 0.230, -0.10,  1.00, "B"],
	"porto_novo":        [0.405, 0.185,  0.00,  1.00, "T"],
	"al_manar":          [0.505, 0.170, -0.15,  1.00, "R"],
	"corsairs_rest":     [0.445, 0.365, -0.35, -0.94, "R"],
	# West Africa (sweeping continental coast, Cape, & Bight of Palm Cove)
	"sun_harbor":        [0.275, 0.555, -0.15, -0.98, "T"],
	"iron_point":        [0.395, 0.640,  0.92, -0.38, "R"],
	"palm_cove":         [0.175, 0.695, -0.96, -0.25, "L"],
	"pearl_shallows":    [0.235, 0.840, -0.82,  0.57, "L"],
	# East Indies (sweeping eastern peninsula + winding Spice Archipelago straits)
	"crosswind_isle":    [0.625, 0.435, -0.92,  0.38, "L"],
	"jade_port":         [0.680, 0.240, -0.35,  0.94, "L"],
	"monsoon_reach":     [0.750, 0.390, -0.65,  0.76, "R"],
	"spice_narrows":     [0.735, 0.550, -0.85,  0.52, "R"],
	"silk_haven":        [0.805, 0.185, -0.15,  0.98, "T"],
	"dragons_gate":      [0.890, 0.320, -0.94,  0.34, "L"],
	# South Seas (far volcanic peaks, typhoon atoll, & coral reef kingdom)
	"ember_isle":        [0.655, 0.760, -0.78, -0.62, "L"],
	"typhoon_anchorage": [0.770, 0.845,  0.05, -0.99, "B"],
	"coral_throne":      [0.875, 0.705, -0.86, -0.50, "R"],
}

func build_from_json(json_path: String = "res://data/world_content.json") -> void:
	var text := FileAccess.get_file_as_string(json_path)
	var parsed: Variant = JSON.parse_string(text)
	assert(typeof(parsed) == TYPE_DICTIONARY, "Failed to parse world_content.json")
	var data: Dictionary = parsed

	ports.clear()
	ships.clear()
	routes.clear()
	goods.clear()
	contracts.clear()
	captains.clear()
	mates.clear()
	discoveries.clear()
	for s in data.get("ships", []):
		ships.append(s)
	for r in data.get("routes", []):
		routes.append(r)
	for g in data.get("goods", []):
		goods.append(g)
	for c in data.get("contracts", []):
		contracts.append(c)
	for cap in data.get("captains", []):
		captains.append(cap)
	for m in data.get("mates", []):
		mates.append(m)

	# 1. C++ multi-octave noise at full 512x384 resolution (< 10ms)
	var n_big := FastNoiseLite.new()
	n_big.seed = 1494
	n_big.noise_type = FastNoiseLite.TYPE_SIMPLEX_SMOOTH
	n_big.frequency = 0.012
	n_big.fractal_type = FastNoiseLite.FRACTAL_FBM
	n_big.fractal_octaves = 5
	n_big.fractal_lacunarity = 2.08
	n_big.fractal_gain = 0.53
	var raw_big := n_big.get_image(GRID_W, GRID_H, false, false, false).get_data()

	var n_ridge := FastNoiseLite.new()
	n_ridge.seed = 7711
	n_ridge.noise_type = FastNoiseLite.TYPE_SIMPLEX_SMOOTH
	n_ridge.frequency = 0.020
	n_ridge.fractal_type = FastNoiseLite.FRACTAL_RIDGED
	n_ridge.fractal_octaves = 4
	var raw_ridge := n_ridge.get_image(GRID_W, GRID_H, false, false, false).get_data()

	var n_moist := FastNoiseLite.new()
	n_moist.seed = 9091
	n_moist.noise_type = FastNoiseLite.TYPE_SIMPLEX_SMOOTH
	n_moist.frequency = 0.017
	n_moist.fractal_type = FastNoiseLite.FRACTAL_FBM
	n_moist.fractal_octaves = 4
	var raw_moist := n_moist.get_image(GRID_W, GRID_H, false, false, false).get_data()

	# 2. Compute continental macro-shapes on coarse 128x96 grid (~12k cells),
	#    writing raw RG8 bytes directly instead of 12,288 set_pixel calls,
	#    then upscale via C++ cubic interpolation to 512x384!
	var cw := 128
	var ch := 96
	var macro_buf := PackedByteArray()
	macro_buf.resize(cw * ch * 2)

	var land_lobes := [
		# NW North Atlantic: dramatic fjords & rocky peninsula
		[0.075, 0.135, 0.105, 0.095, 0.57],
		[0.165, 0.075, 0.110, 0.075, 0.59],
		[0.220, 0.190, 0.068, 0.065, 0.44],
		[0.055, 0.260, 0.052, 0.065, 0.47],
		# Mediterranean: sinuous Iberian/Italian/Anatolian mainland coast
		[0.320, 0.135, 0.108, 0.082, 0.57],
		[0.420, 0.105, 0.105, 0.072, 0.59],
		[0.530, 0.110, 0.092, 0.082, 0.56],
		[0.585, 0.185, 0.050, 0.060, 0.40],
		# Corsair's Rest: craggy fortified pirate isle in central Mediterranean
		[0.455, 0.392, 0.040, 0.033, 0.48],
		# West Africa: sweeping golden continent with western Cape & southern Bight bay
		[0.255, 0.625, 0.102, 0.082, 0.58],
		[0.360, 0.695, 0.082, 0.095, 0.56],
		[0.205, 0.720, 0.068, 0.072, 0.50],
		[0.300, 0.855, 0.088, 0.068, 0.54],
		[0.370, 0.805, 0.062, 0.072, 0.48],
		# East Indies: rich eastern peninsula + Spice Archipelago straits
		[0.725, 0.145, 0.098, 0.082, 0.56],
		[0.835, 0.115, 0.108, 0.082, 0.58],
		[0.915, 0.240, 0.072, 0.108, 0.56],
		[0.935, 0.365, 0.052, 0.082, 0.46],
		[0.648, 0.425, 0.038, 0.033, 0.48],
		[0.780, 0.370, 0.048, 0.038, 0.50],
		[0.772, 0.540, 0.050, 0.039, 0.50],
		[0.855, 0.495, 0.034, 0.030, 0.42],
		# South Seas: dramatic volcanic peaks & coral atolls
		[0.675, 0.780, 0.044, 0.036, 0.56],
		[0.772, 0.875, 0.044, 0.034, 0.50],
		[0.898, 0.722, 0.044, 0.038, 0.50],
		# Uncharted scenic islands, reefs & rocky waypoints across open seas!
		[0.305, 0.405, 0.022, 0.018, 0.40],
		[0.545, 0.525, 0.026, 0.021, 0.42],
		[0.115, 0.445, 0.023, 0.019, 0.41],
		[0.575, 0.295, 0.021, 0.017, 0.39],
		[0.495, 0.765, 0.025, 0.020, 0.40],
		[0.145, 0.555, 0.018, 0.015, 0.38],
		[0.610, 0.625, 0.020, 0.017, 0.39],
		[0.835, 0.615, 0.019, 0.016, 0.38],
	]

	var sea_basins := [
		[0.165, 0.425, 0.165, 0.140, 0.38],
		[0.370, 0.305, 0.140, 0.072, 0.28],
		[0.555, 0.445, 0.120, 0.340, 0.42],
		[0.755, 0.655, 0.180, 0.068, 0.30],
		[0.250, 0.150, 0.060, 0.068, 0.24], # North Atlantic - Med fjord strait
		[0.632, 0.140, 0.065, 0.098, 0.28], # Med - East Indies strait
		[0.185, 0.805, 0.054, 0.054, 0.22], # Bight of Palm Cove
		[0.435, 0.775, 0.055, 0.065, 0.20], # Southern Cape indentation
	]

	var inv_cw := 1.0 / float(cw - 1)
	var inv_ch := 1.0 / float(ch - 1)
	var idx_macro := 0
	for y in range(ch):
		var vn := float(y) * inv_ch
		var edge_v := minf(vn, 1.0 - vn)
		for x in range(cw):
			var un := float(x) * inv_cw
			var e := 0.22
			var edge_d := minf(minf(un, 1.0 - un), edge_v)
			var edge_mask := smoothstep(0.018, 0.082, edge_d)

			for lobe in land_lobes:
				var dx := (un - float(lobe[0])) / float(lobe[2])
				var dy := (vn - float(lobe[1])) / float(lobe[3])
				var d2 := dx * dx + dy * dy
				if d2 < 4.5:
					e += float(lobe[4]) * exp(-d2 * 1.42)

			for basin in sea_basins:
				var dx := (un - float(basin[0])) / float(basin[2])
				var dy := (vn - float(basin[1])) / float(basin[3])
				var d2 := dx * dx + dy * dy
				if d2 < 4.5:
					e -= float(basin[4]) * exp(-d2 * 1.50)

			var b := _region_biome_at(un, vn)
			macro_buf[idx_macro] = clampi(int(round(clampf(e * edge_mask, 0.02, 0.98) * 255.0)), 0, 255)
			macro_buf[idx_macro + 1] = clampi(int(round(b * 255.0)), 0, 255)
			idx_macro += 2

	var macro_img := Image.create_from_data(cw, ch, false, Image.FORMAT_RG8, macro_buf)
	macro_img.resize(GRID_W, GRID_H, Image.INTERPOLATE_CUBIC)
	var macro_bytes := macro_img.get_data()

	var total := GRID_W * GRID_H
	elev_grid = PackedFloat32Array()
	elev_grid.resize(total)
	biome_grid = PackedFloat32Array()
	biome_grid.resize(total)
	shore_grid = PackedFloat32Array()
	shore_grid.resize(total)
	water_mask = PackedByteArray()
	water_mask.resize(total)

	for i in range(total):
		var o := i * 2
		var e := float(macro_bytes[o]) / 255.0
		var b := float(macro_bytes[o + 1]) / 255.0
		var nb := (float(raw_big[i]) / 255.0 - 0.5) * 2.0
		var nr := float(raw_ridge[i]) / 255.0
		e = e + nb * 0.155
		if e > SEA_LEVEL:
			var land_h := e - SEA_LEVEL
			e = SEA_LEVEL + land_h * 0.62 + nr * smoothstep(0.0, 0.16, land_h) * 0.26
		elev_grid[i] = clampf(e, 0.02, 0.98)
		biome_grid[i] = b

	# 3. Place all 20 ports on organic sheltered coastal harbours
	var raw_ports: Array = data.get("ports", [])
	for p_raw in raw_ports:
		var p: Dictionary = p_raw.duplicate(true)
		var pid: String = p["id"]
		var lay: Array = PORT_LAYOUT.get(pid, [0.4, 0.2, 0.0, 1.0, "R"])
		var gx := clampi(int(round(float(lay[0]) * float(GRID_W))), 24, GRID_W - 25)
		var gy := clampi(int(round(float(lay[1]) * float(GRID_H))), 24, GRID_H - 25)
		var sea_dir := Vector2(float(lay[2]), float(lay[3])).normalized()
		var lbl_side: String = String(lay[4])

		_sculpt_port_harbour(gx, gy, sea_dir, raw_big)

		var town_pos := Vector2(float(gx) + 0.5, float(gy) + 0.5) * CELL_PX
		var dock_grid := Vector2(float(gx), float(gy)) + sea_dir * 4.5
		var dock_pos := (dock_grid + Vector2(0.5, 0.5)) * CELL_PX

		p["grid_pos"] = Vector2i(gx, gy)
		p["town_pos"] = town_pos
		p["dock_pos"] = dock_pos
		p["sea_dir"] = sea_dir
		p["label_side"] = lbl_side
		p["discovered"] = (pid == "porto_novo")
		ports.append(p)

	# 4. Water mask, 20/20 connectivity guarantee, ocean currents, discoveries, & texture bake
	_rebuild_water_mask()
	_ensure_all_ports_connected()
	_compute_shore_distance()
	_bake_world_texture(raw_moist)
	_build_ocean_currents()
	_place_world_discoveries(data.get("discoveries", []))

func _place_world_discoveries(raw_list: Array) -> void:
	discoveries.clear()
	reachable_discovery_count = 0
	for d_raw in raw_list:
		var d: Dictionary = d_raw.duplicate(true)
		var target := Vector2(float(d.get("u", 0.5)) * WORLD_W, float(d.get("v", 0.5)) * WORLD_H)
		var wpos := _snap_to_open_water(target)
		d["world_pos"] = wpos
		d["discovered"] = false
		d["reported"] = false
		discoveries.append(d)
		if is_navigable(wpos, 0.005):
			reachable_discovery_count += 1

func reset_discoveries() -> void:
	for d in discoveries:
		d["discovered"] = false
		d["reported"] = false

func _snap_to_open_water(pos: Vector2) -> Vector2:
	if is_navigable(pos, 0.025):
		return pos
	var c := world_to_grid(pos)
	for r in range(1, 24):
		for dy in range(-r, r + 1):
			for dx in range(-r, r + 1):
				if absi(dx) != r and absi(dy) != r:
					continue
				var gx := clampi(c.x + dx, 8, GRID_W - 9)
				var gy := clampi(c.y + dy, 8, GRID_H - 9)
				if water_mask[gy * GRID_W + gx] == 1:
					var wp := Vector2(float(gx) + 0.5, float(gy) + 0.5) * CELL_PX
					if is_navigable(wp, 0.025):
						return wp
	return pos

func _build_ocean_currents() -> void:
	# 4 Named Age-of-Sail Ocean Current Highways (spline points in normalized 0..1 world UVs, width in world px, strength in px/s)
	var defs := [
		{
			"name": "North Atlantic Drift",
			"width": 1450.0,
			"strength": 56.0, # ~3.1 knots!
			"uvs": [Vector2(0.05, 0.34), Vector2(0.14, 0.33), Vector2(0.24, 0.33), Vector2(0.35, 0.30), Vector2(0.46, 0.27), Vector2(0.56, 0.26)],
		},
		{
			"name": "Canary & Gold Coast Current",
			"width": 1350.0,
			"strength": 52.0, # ~2.9 knots south along West Africa!
			"uvs": [Vector2(0.24, 0.42), Vector2(0.16, 0.52), Vector2(0.10, 0.65), Vector2(0.11, 0.78), Vector2(0.19, 0.90), Vector2(0.34, 0.94)],
		},
		{
			"name": "Equatorial Trade Current",
			"width": 1500.0,
			"strength": 62.0, # ~3.4 knots eastbound highway across the Central Sea!
			"uvs": [Vector2(0.45, 0.58), Vector2(0.52, 0.52), Vector2(0.58, 0.48), Vector2(0.67, 0.52), Vector2(0.70, 0.62)],
		},
		{
			"name": "Monsoon & Coral Gyre",
			"width": 1400.0,
			"strength": 58.0, # ~3.2 knots sweeping the East Indies & South Seas!
			"uvs": [Vector2(0.92, 0.52), Vector2(0.84, 0.62), Vector2(0.75, 0.67), Vector2(0.64, 0.68), Vector2(0.55, 0.74), Vector2(0.58, 0.88)],
		},
	]

	current_streams.clear()
	for def in defs:
		var pts := PackedVector2Array()
		for uv in def["uvs"]:
			pts.append(Vector2(uv.x * WORLD_W, uv.y * WORLD_H))
		current_streams.append({
			"name": def["name"],
			"width": float(def["width"]),
			"strength": float(def["strength"]),
			"points": pts,
		})

func get_current_info_at(pos: Vector2) -> Dictionary:
	# Smooth vector blend of all named ocean current splines plus gentle background gyre
	var vec := Vector2.ZERO
	var strongest_name := ""
	var strongest_mag := 0.0

	for st in current_streams:
		var pts: PackedVector2Array = st["points"]
		var half_w: float = st["width"]
		var strength: float = st["strength"]
		var best_dist := 1e9
		var best_tan := Vector2.ZERO
		for i in range(pts.size() - 1):
			var a := pts[i]
			var b := pts[i + 1]
			var ab := b - a
			var len_sq := ab.length_squared()
			if len_sq < 1.0:
				continue
			var t := clampf((pos - a).dot(ab) / len_sq, 0.0, 1.0)
			var proj := a + ab * t
			var d := pos.distance_to(proj)
			if d < best_dist:
				best_dist = d
				best_tan = ab.normalized()
		if best_dist < half_w:
			var falloff := smoothstep(half_w, half_w * 0.15, best_dist)
			var contrib := best_tan * (strength * falloff)
			vec += contrib
			if contrib.length() > strongest_mag:
				strongest_mag = contrib.length()
				strongest_name = String(st["name"])

	var knots := vec.length() / 18.0
	return {
		"vec": vec,
		"dir": vec.normalized() if vec.length() > 1.0 else Vector2.ZERO,
		"knots": knots,
		"name": strongest_name if knots >= 0.6 else "",
	}

func get_current_at(pos: Vector2) -> Vector2:
	return get_current_info_at(pos)["vec"]

func _sculpt_port_harbour(gx: int, gy: int, sea_dir: Vector2, raw_big: PackedByteArray) -> void:
	var land_center := Vector2(float(gx), float(gy)) - sea_dir * 3.5
	var cove_center := Vector2(float(gx), float(gy)) + sea_dir * 5.2
	var approach_center := Vector2(float(gx), float(gy)) + sea_dir * 11.5

	for dy in range(-18, 19):
		var yy := gy + dy
		if yy < 3 or yy >= GRID_H - 3:
			continue
		for dx in range(-18, 19):
			var xx := gx + dx
			if xx < 3 or xx >= GRID_W - 3:
				continue
			var pos := Vector2(float(xx), float(yy))
			var idx := yy * GRID_W + xx
			var e := elev_grid[idx]
			var nb := (float(raw_big[idx]) / 255.0 - 0.5) * 0.055

			var d_land := pos.distance_to(land_center)
			if d_land < 7.5:
				var boost := smoothstep(7.5, 1.8, d_land)
				e = maxf(e, 0.525 + boost * 0.11 + nb * 0.5)

			var d_cove := pos.distance_to(cove_center)
			if d_cove < 7.2:
				var cut := smoothstep(7.2, 2.0, d_cove)
				e = minf(e, lerpf(e, 0.34 + nb * 0.4, cut))

			var d_app := pos.distance_to(approach_center)
			if d_app < 9.0:
				var cut2 := smoothstep(9.0, 2.8, d_app)
				e = minf(e, lerpf(e, 0.28 + nb * 0.3, cut2))

			elev_grid[idx] = clampf(e, 0.02, 0.98)

func _region_biome_at(un: float, vn: float) -> float:
	var centers := [
		[0.14, 0.18, 0.00], # North Atlantic
		[0.41, 0.21, 0.25], # Mediterranean
		[0.27, 0.71, 0.50], # West Africa
		[0.77, 0.34, 0.75], # East Indies
		[0.77, 0.78, 1.00], # South Seas
	]
	var w_sum := 0.0
	var b_sum := 0.0
	for c in centers:
		var dx := un - float(c[0])
		var dy := vn - float(c[1])
		var w := 1.0 / (dx * dx + dy * dy + 0.022)
		w = w * w
		w_sum += w
		b_sum += w * float(c[2])
	return clampf(b_sum / maxf(w_sum, 0.0001), 0.0, 1.0)

func _rebuild_water_mask() -> void:
	for i in range(GRID_W * GRID_H):
		water_mask[i] = 1 if elev_grid[i] < (SEA_LEVEL - 0.012) else 0

func _ensure_all_ports_connected() -> void:
	var start_port := get_port_by_id("porto_novo")
	if start_port.is_empty():
		return
	var start_cell := world_to_grid(start_port["dock_pos"])
	var visited := _bfs_water(start_cell)
	var carved := false

	for p in ports:
		var cell := world_to_grid(p["dock_pos"])
		if visited[cell.y * GRID_W + cell.x] == 0:
			carved = true
			var sd: Vector2 = p["sea_dir"]
			var cur := Vector2(cell)
			for _step in range(45):
				var ci := Vector2i(clampi(int(round(cur.x)), 4, GRID_W - 5), clampi(int(round(cur.y)), 4, GRID_H - 5))
				if visited[ci.y * GRID_W + ci.x] == 1:
					break
				for dy in range(-4, 5):
					for dx in range(-4, 5):
						if dx * dx + dy * dy <= 16:
							var xx := clampi(ci.x + dx, 2, GRID_W - 3)
							var yy := clampi(ci.y + dy, 2, GRID_H - 3)
							elev_grid[yy * GRID_W + xx] = minf(elev_grid[yy * GRID_W + xx], 0.35)
				cur += sd * 3.0
	if carved:
		_rebuild_water_mask()
		visited = _bfs_water(start_cell)

	reachable_port_count = 0
	for p in ports:
		var cell := world_to_grid(p["dock_pos"])
		if visited[cell.y * GRID_W + cell.x] == 1:
			reachable_port_count += 1

func _bfs_water(start: Vector2i) -> PackedByteArray:
	var total := GRID_W * GRID_H
	var vis := PackedByteArray()
	vis.resize(total)
	var sx := clampi(start.x, 1, GRID_W - 2)
	var sy := clampi(start.y, 1, GRID_H - 2)
	var start_idx := sy * GRID_W + sx
	var queue := PackedInt32Array()
	queue.resize(total)
	queue[0] = start_idx
	vis[start_idx] = 1
	var head := 0
	var tail := 1
	while head < tail:
		var idx := queue[head]
		head += 1
		var cx := idx % GRID_W
		var cy := idx / GRID_W
		if cx + 1 < GRID_W:
			var nidx := idx + 1
			if vis[nidx] == 0 and water_mask[nidx] == 1:
				vis[nidx] = 1
				queue[tail] = nidx
				tail += 1
		if cx > 0:
			var nidx := idx - 1
			if vis[nidx] == 0 and water_mask[nidx] == 1:
				vis[nidx] = 1
				queue[tail] = nidx
				tail += 1
		if cy + 1 < GRID_H:
			var nidx := idx + GRID_W
			if vis[nidx] == 0 and water_mask[nidx] == 1:
				vis[nidx] = 1
				queue[tail] = nidx
				tail += 1
		if cy > 0:
			var nidx := idx - GRID_W
			if vis[nidx] == 0 and water_mask[nidx] == 1:
				vis[nidx] = 1
				queue[tail] = nidx
				tail += 1
	return vis

func _compute_shore_distance() -> void:
	for i in range(GRID_W * GRID_H):
		shore_grid[i] = clampf(1.0 - absf(elev_grid[i] - SEA_LEVEL) * 6.5, 0.0, 1.0)

func _bake_world_texture(raw_moist: PackedByteArray) -> void:
	var bytes := PackedByteArray()
	bytes.resize(GRID_W * GRID_H * 4)
	for i in range(GRID_W * GRID_H):
		var o := i * 4
		bytes[o] = clampi(int(round(elev_grid[i] * 255.0)), 0, 255)
		bytes[o + 1] = clampi(int(round(biome_grid[i] * 255.0)), 0, 255)
		bytes[o + 2] = clampi(int(round(shore_grid[i] * 255.0)), 0, 255)
		bytes[o + 3] = raw_moist[i]
	world_image = Image.create_from_data(GRID_W, GRID_H, false, Image.FORMAT_RGBA8, bytes)
	world_texture = ImageTexture.create_from_image(world_image)

func world_to_grid(pos: Vector2) -> Vector2i:
	return Vector2i(
		clampi(int(floor(pos.x / CELL_PX)), 0, GRID_W - 1),
		clampi(int(floor(pos.y / CELL_PX)), 0, GRID_H - 1)
	)

func world_to_uv(pos: Vector2) -> Vector2:
	return Vector2(clampf(pos.x / WORLD_W, 0.0, 1.0), clampf(pos.y / WORLD_H, 0.0, 1.0))

func sample_elevation(pos: Vector2) -> float:
	var fx := clampf(pos.x / CELL_PX - 0.5, 0.0, float(GRID_W - 2))
	var fy := clampf(pos.y / CELL_PX - 0.5, 0.0, float(GRID_H - 2))
	var x0 := int(floor(fx))
	var y0 := int(floor(fy))
	var tx := fx - float(x0)
	var ty := fy - float(y0)
	var e00 := elev_grid[y0 * GRID_W + x0]
	var e10 := elev_grid[y0 * GRID_W + x0 + 1]
	var e01 := elev_grid[(y0 + 1) * GRID_W + x0]
	var e11 := elev_grid[(y0 + 1) * GRID_W + x0 + 1]
	return lerpf(lerpf(e00, e10, tx), lerpf(e01, e11, tx), ty)

func is_navigable(pos: Vector2, margin: float = 0.012) -> bool:
	if pos.x < 160.0 or pos.y < 160.0 or pos.x > WORLD_W - 160.0 or pos.y > WORLD_H - 160.0:
		return false
	return sample_elevation(pos) < (SEA_LEVEL - margin)

func get_region_name_at(pos: Vector2) -> String:
	var un := clampf(pos.x / WORLD_W, 0.0, 1.0)
	var vn := clampf(pos.y / WORLD_H, 0.0, 1.0)
	if un < 0.27 and vn < 0.42:
		return "North Atlantic"
	if un < 0.57 and vn < 0.45:
		return "Mediterranean Sea"
	if un < 0.52:
		return "West African Coast"
	if vn < 0.62:
		return "East Indies"
	return "South Seas"

func get_wind_at(pos: Vector2, day_float: float) -> Dictionary:
	# Realistic Age-of-Sail Hadley/Ferrel wind belts + seasonal Monsoon shift + smooth spatial pressure wave
	var un := clampf(pos.x / WORLD_W, 0.0, 1.0)
	var vn := clampf(pos.y / WORLD_H, 0.0, 1.0)
	var pressure_wave := sin(day_float * 0.22 + un * 4.2 + vn * 2.1) * 0.35
	var gust := sin(day_float * 0.65 + un * 6.0 - vn * 5.0) * 2.8

	var base_angle := 0.38
	var base_knots := 11.5
	var belt_name := "Mediterranean Breezes"

	if un < 0.27 and vn < 0.43:
		# Brisk Prevailing Westerlies (W -> E)
		base_angle = 0.14 + pressure_wave * 0.9
		base_knots = 16.5 + gust * 1.2
		belt_name = "Prevailing Westerlies"
	elif un < 0.52 and vn >= 0.45:
		# Classic NE Trade Winds (NE -> SW highway along West Africa)
		base_angle = 2.32 + pressure_wave * 0.55
		base_knots = 15.0 + gust * 0.85
		belt_name = "NE Trade Winds"
	elif un >= 0.52 and vn < 0.62:
		# Seasonal Monsoon (slowly swings every ~30 days between SW Summer & NE Winter monsoon!)
		var monsoon_season := sin(day_float * (TAU / 60.0))
		base_angle = lerpf(2.35, -0.78, monsoon_season * 0.5 + 0.5) + pressure_wave * 0.45
		base_knots = 14.5 + absf(monsoon_season) * 4.5 + gust
		belt_name = "SW Monsoon" if monsoon_season >= 0.0 else "NE Monsoon"
	elif un >= 0.52 and vn >= 0.62:
		# Fierce Southern Roaring Trades
		base_angle = -2.55 + pressure_wave * 1.05
		base_knots = 18.0 + gust * 1.35
		belt_name = "Roaring Trades"
	else:
		# Mediterranean variable winds with gentle sea breezes
		base_angle = 0.42 + pressure_wave * 0.95
		base_knots = 11.5 + gust * 0.9
		belt_name = "Mediterranean Breezes"

	var dir := Vector2(cos(base_angle), sin(base_angle)).normalized()
	return {
		"dir": dir,
		"angle": base_angle,
		"knots": clampf(base_knots, 4.5, 28.0),
		"strength": clampf((base_knots - 4.0) / 22.0, 0.15, 1.0),
		"belt": belt_name,
	}

func get_port_by_id(port_id: String) -> Dictionary:
	for p in ports:
		if p["id"] == port_id:
			return p
	return {}

func find_nearest_discovered_port(pos: Vector2) -> Dictionary:
	var best: Dictionary = get_port_by_id("porto_novo")
	var best_d := 1e12
	for p in ports:
		if not bool(p.get("discovered", false)):
			continue
		var d := pos.distance_to(p["dock_pos"])
		if d < best_d:
			best_d = d
			best = p
	return best

func find_water_path(from_pos: Vector2, to_pos: Vector2) -> PackedVector2Array:
	var step_n := 4
	var cw := GRID_W / step_n
	var ch := GRID_H / step_n
	var start := world_to_grid(from_pos) / step_n
	var goal := world_to_grid(to_pos) / step_n
	var total := cw * ch
	var parent := PackedInt32Array()
	parent.resize(total)
	parent.fill(-1)

	var s_idx := clampi(start.y, 0, ch - 1) * cw + clampi(start.x, 0, cw - 1)
	var g_idx := clampi(goal.y, 0, ch - 1) * cw + clampi(goal.x, 0, cw - 1)
	var queue: Array[int] = [s_idx]
	parent[s_idx] = s_idx
	var head := 0
	var dirs: Array[int] = [1, -1, cw, -cw, cw + 1, cw - 1, -cw + 1, -cw - 1]
	var found := false

	while head < queue.size():
		var cur := queue[head]
		head += 1
		if cur == g_idx:
			found = true
			break
		var cx: int = cur % cw
		var cy: int = cur / cw
		for d in dirs:
			var nxt: int = cur + d
			if nxt < 0 or nxt >= total or parent[nxt] != -1:
				continue
			var nx: int = nxt % cw
			var ny: int = nxt / cw
			if absi(nx - cx) > 1 or absi(ny - cy) > 1:
				continue
			if water_mask[(ny * step_n) * GRID_W + (nx * step_n)] == 1 or nxt == g_idx:
				parent[nxt] = cur
				queue.append(nxt)

	var out := PackedVector2Array()
	if not found:
		out.append(to_pos)
		return out

	var rev: Array[Vector2] = []
	var cur := g_idx
	while cur != s_idx and cur != -1:
		var cx := cur % cw
		var cy := cur / cw
		rev.append(Vector2(float(cx * step_n + 2) * CELL_PX, float(cy * step_n + 2) * CELL_PX))
		cur = parent[cur]
	rev.reverse()
	for i in range(0, rev.size(), 2):
		out.append(rev[i])
	out.append(to_pos)
	return out
