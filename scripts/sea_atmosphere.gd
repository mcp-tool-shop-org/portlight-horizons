class_name SeaAtmosphere
extends Node2D

var world_data: WorldMapData
var _wind_streaks: Array[Dictionary] = []
var _rain_drops: Array[Dictionary] = []
var _birds: Array[Dictionary] = []
var _current_motifs: Array[Dictionary] = []
var _time: float = 0.0
var _wind_dir: Vector2 = Vector2.RIGHT
var _wind_strength: float = 0.5
var _night_factor: float = 0.0
var _storm_intensity: float = 0.0

func setup(p_world: WorldMapData) -> void:
	world_data = p_world
	var rng := RandomNumberGenerator.new()
	rng.seed = 1522

	# 28 drifting translucent wind ribbons around the camera
	for _i in range(28):
		_wind_streaks.append({
			"offset": Vector2(rng.randf_range(-780.0, 780.0), rng.randf_range(-460.0, 460.0)),
			"len": rng.randf_range(38.0, 92.0),
			"speed": rng.randf_range(0.75, 1.40),
			"phase": rng.randf_range(0.0, TAU),
		})

	# 90 rain streaks for active storm fronts
	for _r in range(90):
		_rain_drops.append({
			"offset": Vector2(rng.randf_range(-740.0, 740.0), rng.randf_range(-440.0, 440.0)),
			"speed": rng.randf_range(420.0, 680.0),
			"len": rng.randf_range(16.0, 32.0),
		})

	# Coastal seabirds circling near harbours
	for p in world_data.ports:
		if rng.randf() < 0.75:
			var center: Vector2 = p["dock_pos"] + Vector2(rng.randf_range(-80, 80), rng.randf_range(-80, 80))
			for _b in range(2):
				_birds.append({
					"center": center,
					"radius": rng.randf_range(34.0, 86.0),
					"angle": rng.randf_range(0.0, TAU),
					"ang_speed": rng.randf_range(0.32, 0.62) * (1.0 if rng.randf() > 0.5 else -1.0),
					"flap_phase": rng.randf_range(0.0, TAU),
				})

	# Precompute flowing Ocean Current visual stream chevrons along all 4 named ocean highways!
	_current_motifs.clear()
	for st in world_data.current_streams:
		var pts: PackedVector2Array = st["points"]
		for seg in range(pts.size() - 1):
			var a := pts[seg]
			var b := pts[seg + 1]
			var seg_len := a.distance_to(b)
			var dir := (b - a).normalized()
			var perp := Vector2(-dir.y, dir.x)
			var count := int(seg_len / 260.0)
			for k in range(count):
				var base := a.lerp(b, float(k) / float(maxi(count, 1)))
				for lane in [-1.0, 0.0, 1.0]:
					var mp: Vector2 = base + perp * (float(lane) * 260.0 + rng.randf_range(-55.0, 55.0))
					if world_data.is_navigable(mp, 0.03):
						_current_motifs.append({
							"pos": mp,
							"dir": dir,
							"phase": rng.randf_range(0.0, TAU),
						})

func update_atmosphere(dt: float, cam_pos: Vector2, wind: Dictionary, night_factor: float, storm_intensity: float) -> void:
	_time += dt
	_wind_dir = wind["dir"]
	_wind_strength = float(wind["strength"])
	_night_factor = night_factor
	_storm_intensity = storm_intensity
	position = cam_pos

	var drift := _wind_dir * (82.0 + _wind_strength * 165.0 + _storm_intensity * 180.0) * dt
	for st in _wind_streaks:
		var off: Vector2 = st["offset"] + drift * float(st["speed"])
		if off.x > 800.0: off.x -= 1600.0
		if off.x < -800.0: off.x += 1600.0
		if off.y > 480.0: off.y -= 960.0
		if off.y < -480.0: off.y += 960.0
		st["offset"] = off

	if _storm_intensity > 0.18:
		var rain_dir := (_wind_dir * 0.45 + Vector2(0.0, 1.0)).normalized()
		for rd in _rain_drops:
			var roff: Vector2 = rd["offset"] + rain_dir * float(rd["speed"]) * dt
			if roff.x > 760.0: roff.x -= 1520.0
			if roff.x < -760.0: roff.x += 1520.0
			if roff.y > 460.0: roff.y -= 920.0
			if roff.y < -460.0: roff.y += 920.0
			rd["offset"] = roff

	for b in _birds:
		b["angle"] = float(b["angle"]) + float(b["ang_speed"]) * dt

	queue_redraw()

func _draw() -> void:
	# 1. VISIBLE FLOWING OCEAN CURRENT CHEVRONS (classic Uncharted Waters feel!)
	var cur_alpha_base := 0.34 * (1.0 - _night_factor * 0.45)
	for cm in _current_motifs:
		var wp: Vector2 = cm["pos"]
		var lp := wp - position
		if absf(lp.x) > 840.0 or absf(lp.y) > 520.0:
			continue
		var dir: Vector2 = cm["dir"]
		var perp := Vector2(-dir.y, dir.x)
		var cycle := fposmod(_time * 0.65 + float(cm["phase"]), 1.0)
		var fade := sin(cycle * PI)
		var shift := dir * ((cycle - 0.5) * 68.0)
		var c := lp + shift
		var col := Color(0.56, 0.92, 0.94, cur_alpha_base * fade)
		# Soft stream line + subtle chevron arrowhead
		draw_line(c - dir * 24.0, c + dir * 16.0, Color(col.r, col.g, col.b, col.a * 0.65), 2.2, true)
		var chev := PackedVector2Array([
			c + dir * 8.0 - perp * 7.5,
			c + dir * 19.0,
			c + dir * 8.0 + perp * 7.5,
		])
		draw_polyline(chev, col, 2.2, true)

	# 2. Flowing wind ribbons aligned to live wind vector
	var base_alpha := (0.11 + 0.15 * _wind_strength + 0.12 * _storm_intensity) * (1.0 - _night_factor * 0.42)
	var wperp := Vector2(-_wind_dir.y, _wind_dir.x)
	for st in _wind_streaks:
		var p0: Vector2 = st["offset"]
		var l: float = st["len"] * (0.75 + 0.55 * _wind_strength)
		var pulse := 0.45 + 0.55 * sin(_time * 2.1 + float(st["phase"]))
		var col := Color(0.95, 0.96, 0.92, base_alpha * pulse)
		var pts := PackedVector2Array([
			p0 - _wind_dir * (l * 0.5),
			p0 + wperp * (sin(_time * 3.0 + float(st["phase"])) * 4.5),
			p0 + _wind_dir * (l * 0.5),
		])
		draw_polyline(pts, col, 1.5, true)

	# 3. Slanted driving rain sheets during storms!
	if _storm_intensity > 0.18:
		var rdir := (_wind_dir * 0.45 + Vector2(0.0, 1.0)).normalized()
		var ra := clampf((_storm_intensity - 0.18) * 0.72, 0.0, 0.58)
		var rcol := Color(0.76, 0.84, 0.92, ra)
		for rd in _rain_drops:
			var p0: Vector2 = rd["offset"]
			draw_line(p0, p0 + rdir * float(rd["len"]), rcol, 1.2)

	# 4. Coastal seabirds (tuck away during fierce storms & night)
	var bird_a := 0.72 * (1.0 - _night_factor * 0.75) * (1.0 - _storm_intensity * 0.9)
	if bird_a > 0.08:
		var bird_col := Color(0.96, 0.95, 0.90, bird_a)
		for b in _birds:
			var ang: float = b["angle"]
			var wp: Vector2 = b["center"] + Vector2(cos(ang), sin(ang)) * float(b["radius"])
			var lp := wp - position
			if absf(lp.x) > 780.0 or absf(lp.y) > 480.0:
				continue
			var flap := sin(_time * 6.5 + float(b["flap_phase"])) * 2.8
			var wing := PackedVector2Array([
				lp + Vector2(-5.5, -flap),
				lp + Vector2(0.0, 1.5),
				lp + Vector2(5.5, -flap),
			])
			draw_polyline(wing, bird_col, 1.4, true)
