class_name StormSystem
extends Node2D

var world_data: WorldMapData
var storms: Array[Dictionary] = []
var lightning_flash: float = 0.0
var _time: float = 0.0
var _lightning_cd: float = 4.0
var _rng := RandomNumberGenerator.new()
var _view_rect: Rect2 = Rect2()
var _had_visible_draw: bool = false

func setup(p_world: WorldMapData) -> void:
	world_data = p_world
	_rng.seed = 1588
	storms.clear()

	# 5 moving cyclonic weather systems patrolling realistic maritime danger zones
	var seeds := [
		["North Atlantic Gale",    Vector2(0.15, 0.34), Vector2(0.06, 0.28), Vector2(0.26, 0.42), 780.0, 22.0, 26.0],
		["Mediterranean Squall",   Vector2(0.47, 0.28), Vector2(0.32, 0.25), Vector2(0.56, 0.41), 620.0, 16.0, 18.0],
		["Equatorial Tempest",     Vector2(0.49, 0.56), Vector2(0.38, 0.45), Vector2(0.62, 0.68), 760.0, 20.0, 24.0],
		["Monsoon Cyclone",        Vector2(0.70, 0.48), Vector2(0.62, 0.32), Vector2(0.86, 0.58), 820.0, 24.0, 28.0],
		["South Seas Typhoon",     Vector2(0.76, 0.74), Vector2(0.60, 0.66), Vector2(0.90, 0.88), 920.0, 28.0, 32.0],
	]

	for idx in range(seeds.size()):
		var s: Array = seeds[idx]
		var pos := Vector2(s[1].x * WorldMapData.WORLD_W, s[1].y * WorldMapData.WORLD_H)
		var min_b := Vector2(s[2].x * WorldMapData.WORLD_W, s[2].y * WorldMapData.WORLD_H)
		var max_b := Vector2(s[3].x * WorldMapData.WORLD_W, s[3].y * WorldMapData.WORLD_H)
		var ang := _rng.randf_range(0.0, TAU)
		storms.append({
			"name": String(s[0]),
			"pos": pos,
			"min_b": min_b,
			"max_b": max_b,
			"radius": float(s[4]),
			"extra_knots": float(s[5]),
			"drift_speed": float(s[6]),
			"vel": Vector2(cos(ang), sin(ang)) * float(s[6]),
			"phase": float(idx) * 1.9,
			"visible_to_player": false,
		})

func step_storms(dt: float, speed_mult: float, player_pos: Vector2, fog_img: Image, view_rect: Rect2 = Rect2()) -> void:
	_time += dt
	_view_rect = view_rect
	var eff_dt := dt * speed_mult
	var any_in_view := false
	var use_cull := _view_rect.has_area()

	for st in storms:
		var pos: Vector2 = st["pos"] + st["vel"] * eff_dt
		var min_b: Vector2 = st["min_b"]
		var max_b: Vector2 = st["max_b"]
		var vel: Vector2 = st["vel"]
		if pos.x < min_b.x:
			pos.x = min_b.x
			vel.x = absf(vel.x)
		elif pos.x > max_b.x:
			pos.x = max_b.x
			vel.x = -absf(vel.x)
		if pos.y < min_b.y:
			pos.y = min_b.y
			vel.y = absf(vel.y)
		elif pos.y > max_b.y:
			pos.y = max_b.y
			vel.y = -absf(vel.y)
		# Gentle organic meandering
		vel = vel.rotated(sin(_time * 0.18 + float(st["phase"])) * 0.12 * eff_dt)
		st["pos"] = pos
		st["vel"] = vel

		var g := world_data.world_to_grid(pos)
		var exp_v := fog_img.get_pixel(g.x, g.y).r
		var rad: float = float(st["radius"])
		var is_vis := (exp_v > 0.30) or (pos.distance_to(player_pos) < rad + 420.0)
		st["visible_to_player"] = is_vis
		if is_vis:
			var in_view := (not use_cull) or _view_rect.intersects(Rect2(pos - Vector2(rad, rad), Vector2(rad * 2.0, rad * 2.0)))
			st["in_view"] = in_view
			if in_view:
				any_in_view = true
		else:
			st["in_view"] = false

	# Lightning flash decays rapidly & triggers periodically when player is inside a strong storm
	lightning_flash = maxf(0.0, lightning_flash - dt * 3.8)
	var player_storm := sample_storm_at(player_pos)
	if float(player_storm["intensity"]) > 0.38:
		_lightning_cd -= dt
		if _lightning_cd <= 0.0:
			lightning_flash = 0.85
			_lightning_cd = _rng.randf_range(3.5, 8.5)

	if any_in_view or _had_visible_draw:
		_had_visible_draw = any_in_view
		queue_redraw()

func sample_storm_at(pos: Vector2) -> Dictionary:
	var best_intensity := 0.0
	var wind_add := Vector2.ZERO
	var storm_name := ""

	for st in storms:
		var center: Vector2 = st["pos"]
		var rad: float = st["radius"]
		var d := pos.distance_to(center)
		if d < rad:
			var norm := clampf(1.0 - d / rad, 0.0, 1.0)
			# Cyclonic tangential wind swirl (strongest in the eye wall ring!)
			var radial := (pos - center).normalized() if d > 2.0 else Vector2.RIGHT
			var tang := Vector2(-radial.y, radial.x)
			var swirl_factor := sin(clampf(d / rad, 0.05, 1.0) * PI)
			wind_add += (tang * 0.85 - radial * 0.15) * (float(st["extra_knots"]) * swirl_factor)
			if norm > best_intensity:
				best_intensity = norm
				storm_name = String(st["name"])

	return {
		"intensity": best_intensity,
		"wind_add_knots": wind_add,
		"name": storm_name,
		"is_rain": best_intensity > 0.22,
	}

func _draw() -> void:
	# Render brooding swirling cyclonic cloud banks and rain rings over the sea
	for st in storms:
		if not bool(st["visible_to_player"]) or not bool(st.get("in_view", true)):
			continue
		var center: Vector2 = st["pos"]
		var rad: float = st["radius"]
		var ph: float = st["phase"]

		# Outer rain shadow over the sea
		draw_circle(center, rad, Color(0.06, 0.10, 0.15, 0.22))
		draw_circle(center, rad * 0.72, Color(0.05, 0.08, 0.13, 0.26))
		draw_circle(center, rad * 0.42, Color(0.04, 0.06, 0.10, 0.30))

		# Swirling spiral cloud bands rotating continuously around the storm eye
		for arm in range(4):
			var base_a := float(arm) * (PI * 0.5) + _time * 0.52 + ph
			var pts := PackedVector2Array()
			for step in range(14):
				var t := float(step) / 13.0
				var r := lerpf(rad * 0.12, rad * 0.92, t)
				var a := base_a + t * 2.15
				pts.append(center + Vector2(cos(a), sin(a)) * r)
			draw_polyline(pts, Color(0.68, 0.75, 0.82, 0.22), 14.0, true)
			draw_polyline(pts, Color(0.84, 0.89, 0.94, 0.16), 5.0, true)

		# Storm eye warning ring
		draw_arc(center, rad * 0.14, 0.0, TAU, 24, Color(0.85, 0.90, 0.96, 0.28), 2.0, true)
