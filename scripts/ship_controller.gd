class_name ShipController
extends Node2D

signal ship_class_changed(ship_info: Dictionary)
signal anchor_toggled(anchored: bool)
signal hull_sunk()

var world_data: WorldMapData
var ship_catalog: Array[Dictionary] = []
var current_ship_idx: int = 2 # Trade Brigantine default

var heading: float = 0.25 # Radians in Godot 2D space (0 = East, PI/2 = South)
var velocity: Vector2 = Vector2.ZERO
var current_knots: float = 0.0 # Speed over ground (including ocean current!)
var sail_knots: float = 0.0    # Speed through water from sails alone
var point_of_sail: String = "BROAD REACH"
var anchored: bool = false
var speed_multiplier: float = 1.0 # Cycles 1x -> 2x -> 3x via Tab

# Real New Horizons Voyage Survival Resources!
var food_days: float = 20.0
var water_days: float = 20.0
var max_supplies_days: float = 24.0
var hull_hp: float = 100.0
var hull_max: float = 100.0
var crew: int = 24
var crew_max: int = 24
var morale: float = 100.0
var silver: int = 650
var half_rations: bool = false
var in_irons_luff: float = 0.0
var storm_warning: String = ""

var mouse_steering: bool = false
var mouse_target_world: Vector2 = Vector2.ZERO

var _ship_textures: Dictionary = {} # sprite_dir -> Array[Texture2D] (8 facings)
var _sprite: Sprite2D
var _shadow_sprite: Sprite2D
var _wake_left: Line2D
var _wake_right: Line2D
var _wake_center: Line2D
var _wake_points: Array[Dictionary] = []
var _bob_time: float = 0.0
var _turn_rate_visual: float = 0.0
var _wake_emit_accum: float = 0.0
var _night_factor: float = 0.0
var _storm_intensity: float = 0.0

func setup(p_world: WorldMapData, start_pos: Vector2) -> void:
	world_data = p_world
	ship_catalog = p_world.ships
	position = start_pos

	for s in ship_catalog:
		var sdir: String = s["sprite_dir"]
		var frames: Array[Texture2D] = []
		for i in range(8):
			frames.append(load("res://assets/ships/%s/%s_f%d.png" % [sdir, sdir, i]) as Texture2D)
		_ship_textures[sdir] = frames

	_wake_center = _make_wake_line(Color(0.90, 0.96, 0.95, 0.42), 12.0)
	_wake_left = _make_wake_line(Color(0.95, 0.98, 0.97, 0.52), 3.4)
	_wake_right = _make_wake_line(Color(0.95, 0.98, 0.97, 0.52), 3.4)

	_shadow_sprite = Sprite2D.new()
	_shadow_sprite.modulate = Color(0.05, 0.09, 0.12, 0.34)
	_shadow_sprite.scale = Vector2(1.05, 0.48)
	_shadow_sprite.position = Vector2(5, 10)
	_shadow_sprite.offset = Vector2(0, -18)
	add_child(_shadow_sprite)

	_sprite = Sprite2D.new()
	_sprite.scale = Vector2(1.12, 1.12)
	_sprite.offset = Vector2(0, -18)
	add_child(_sprite)

	set_ship_class(2) # Trade Brigantine
	_update_facing_sprite()

func _make_wake_line(col: Color, width_px: float) -> Line2D:
	var l := Line2D.new()
	l.top_level = true
	l.z_index = 4
	l.width = width_px
	l.begin_cap_mode = Line2D.LINE_CAP_ROUND
	l.end_cap_mode = Line2D.LINE_CAP_ROUND
	l.joint_mode = Line2D.LINE_JOINT_ROUND
	var grad := Gradient.new()
	grad.set_color(0, Color(col.r, col.g, col.b, 0.0))
	grad.set_color(1, col)
	l.gradient = grad
	var curve := Curve.new()
	curve.add_point(Vector2(0.0, 0.15))
	curve.add_point(Vector2(0.75, 0.85))
	curve.add_point(Vector2(1.0, 0.55))
	l.width_curve = curve
	add_child(l)
	return l

func get_current_ship() -> Dictionary:
	if ship_catalog.is_empty():
		return {"id": "trade_brigantine", "name": "Trade Brigantine", "sprite_dir": "ship_brigantine", "speed": 6, "hull_max": 100}
	return ship_catalog[clampi(current_ship_idx, 0, ship_catalog.size() - 1)]

func set_ship_class(idx: int) -> void:
	if ship_catalog.is_empty():
		return
	current_ship_idx = clampi(idx, 0, ship_catalog.size() - 1)
	var s := get_current_ship()
	var sid: String = s["id"]
	var scale_by_class := {
		"coastal_sloop": 0.96,
		"swift_cutter": 1.02,
		"trade_brigantine": 1.12,
		"merchant_galleon": 1.24,
	}
	var crew_by_class := {
		"coastal_sloop": 12,
		"swift_cutter": 16,
		"trade_brigantine": 24,
		"merchant_galleon": 40,
	}
	var sup_by_class := {
		"coastal_sloop": 14.0,
		"swift_cutter": 18.0,
		"trade_brigantine": 26.0,
		"merchant_galleon": 38.0,
	}
	var sc: float = scale_by_class.get(sid, 1.10)
	_sprite.scale = Vector2(sc, sc)
	_shadow_sprite.scale = Vector2(sc * 0.96, sc * 0.44)

	var old_ratio := hull_hp / maxf(hull_max, 1.0)
	hull_max = float(s.get("hull_max", 100))
	hull_hp = clampf(hull_max * maxf(old_ratio, 0.75), 10.0, hull_max)
	crew_max = int(s.get("crew_max", crew_by_class.get(sid, 24)))
	crew = mini(crew, crew_max)
	if crew < 4:
		crew = crew_max
	max_supplies_days = float(s.get("max_supplies_days", sup_by_class.get(sid, 24.0)))
	food_days = minf(max_supplies_days, maxf(food_days, max_supplies_days * 0.85))
	water_days = minf(max_supplies_days, maxf(water_days, max_supplies_days * 0.85))

	_update_facing_sprite()
	ship_class_changed.emit(s)

func apply_refits(economy: EconomyManager) -> void:
	var s := get_current_ship()
	max_supplies_days = economy.get_effective_supplies_days(s)
	food_days = minf(food_days, max_supplies_days)
	water_days = minf(water_days, max_supplies_days)

func resupply_full() -> void:
	food_days = max_supplies_days
	water_days = max_supplies_days
	morale = minf(100.0, morale + 25.0)
	crew = crew_max

func repair_hull_full() -> void:
	hull_hp = hull_max

func reset_for_new_voyage() -> void:
	resupply_full()
	repair_hull_full()
	morale = 100.0
	half_rations = false
	speed_multiplier = 1.0
	velocity = Vector2.ZERO
	current_knots = 0.0
	sail_knots = 0.0
	anchored = false
	mouse_steering = false
	storm_warning = ""
	in_irons_luff = 0.0
	clear_wake()

func clear_wake() -> void:
	_wake_points.clear()
	if _wake_center != null:
		_wake_center.points = PackedVector2Array()
	if _wake_left != null:
		_wake_left.points = PackedVector2Array()
	if _wake_right != null:
		_wake_right.points = PackedVector2Array()

func toggle_anchor() -> void:
	anchored = not anchored
	anchor_toggled.emit(anchored)

func toggle_rations() -> void:
	half_rations = not half_rations

func consume_day_resources(storm_info: Dictionary, morale_stability: float = 1.0, daily_wages: int = 0) -> String:
	# Called once per in-game day while at sea!
	var burn := 0.5 if half_rations else 1.0
	food_days = maxf(0.0, food_days - burn)
	water_days = maxf(0.0, water_days - burn)

	# Pay crew & officer daily wages smoothly
	var wage_note := ""
	if daily_wages > 0:
		if silver >= daily_wages:
			silver -= daily_wages
		else:
			silver = 0
			morale = maxf(10.0, morale - 4.5 / maxf(morale_stability, 0.5))
			wage_note = "Crew wages unpaid — morale slipping! "

	# Rain squalls catch fresh drinking water in canvas sails!
	if bool(storm_info.get("is_rain", false)):
		water_days = minf(max_supplies_days, water_days + 1.5)

	var stab := maxf(morale_stability, 0.7)
	var alert := ""
	if water_days <= 0.0:
		morale = maxf(0.0, morale - 18.0 / stab)
		crew = maxi(4, crew - (1 if stab >= 1.25 else 2))
		alert = "OUT OF WATER! Crew collapsing — reach a harbour immediately!"
	elif food_days <= 0.0:
		morale = maxf(0.0, morale - 12.0 / stab)
		crew = maxi(4, crew - 1)
		alert = "OUT OF FOOD! Crew starving — make for port!"
	elif half_rations:
		morale = maxf(15.0, morale - 3.5 / stab)
	elif water_days <= 4.0 or food_days <= 4.0:
		alert = "Supplies running low! Water %.0fd · Food %.0fd" % [water_days, food_days]
	else:
		morale = minf(100.0, morale + 1.5 * stab)

	return (wage_note + alert).strip_edges()

func _compute_polar_efficiency(ship_id: String, rel_angle_deg: float) -> Dictionary:
	# Authentic sail polar diagram based on rig type!
	# rel_angle_deg = 0° (sailing straight WITH wind) -> 180° (sailing straight INTO headwind)
	var upwind_deg := 180.0 - rel_angle_deg # 0° = dead into wind (In Irons), 180° = dead downwind
	var dead_zone := 36.0
	var close_eff := 0.62
	var broad_eff := 1.30
	var run_eff := 1.12

	match ship_id:
		"coastal_sloop":
			dead_zone = 26.0
			close_eff = 0.80
			broad_eff = 1.22
			run_eff = 1.04
		"swift_cutter":
			dead_zone = 28.0
			close_eff = 0.78
			broad_eff = 1.26
			run_eff = 1.06
		"trade_brigantine":
			dead_zone = 36.0
			close_eff = 0.62
			broad_eff = 1.30
			run_eff = 1.14
		"merchant_galleon":
			dead_zone = 45.0
			close_eff = 0.44
			broad_eff = 1.38
			run_eff = 1.22

	if upwind_deg < dead_zone:
		# In Irons — sails luff! Forces genuine tacking at ~45° off the wind!
		return {"eff": 0.18, "label": "IN IRONS (TACK!)", "luff": 1.0}
	if upwind_deg < 68.0:
		var t := (upwind_deg - dead_zone) / maxf(68.0 - dead_zone, 1.0)
		return {"eff": lerpf(close_eff * 0.85, close_eff * 1.15, t), "label": "CLOSE-HAULED", "luff": 0.15}
	if upwind_deg < 112.0:
		return {"eff": 0.98, "label": "BEAM REACH", "luff": 0.0}
	if upwind_deg < 156.0:
		return {"eff": broad_eff, "label": "BROAD REACH", "luff": 0.0}
	return {"eff": run_eff, "label": "RUNNING", "luff": 0.0}

func step_sailing(dt: float, wind: Dictionary, current_vec: Vector2, storm_info: Dictionary, p_night: float, input_locked: bool, speed_bonus: float = 0.0, storm_resist_bonus: float = 0.0) -> void:
	_bob_time += dt
	_night_factor = p_night
	_storm_intensity = float(storm_info.get("intensity", 0.0))

	var desired_dir := Vector2.ZERO
	if not input_locked:
		var ix := 0.0
		var iy := 0.0
		if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
			ix += 1.0
		if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
			ix -= 1.0
		if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN):
			iy += 1.0
		if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP):
			iy -= 1.0
		if ix != 0.0 or iy != 0.0:
			desired_dir = Vector2(ix, iy).normalized()
			if anchored:
				anchored = false
				anchor_toggled.emit(false)
		elif mouse_steering:
			var to_mouse := mouse_target_world - position
			if to_mouse.length() > 30.0:
				desired_dir = to_mouse.normalized()
				if anchored:
					anchored = false
					anchor_toggled.emit(false)

	var ship := get_current_ship()
	var stat_speed := float(ship.get("speed", 6))
	var max_turn_rate := clampf(1.55 + (stat_speed - 3.0) * 0.36, 1.55, 4.1)
	var prev_heading := heading

	if desired_dir != Vector2.ZERO:
		var target_angle := desired_dir.angle()
		var diff := angle_difference(heading, target_angle)
		var step_ang := clampf(diff, -max_turn_rate * dt, max_turn_rate * dt)
		heading = wrapf(heading + step_ang, -PI, PI)

	# Fierce storm gusts tug slightly at the helm
	if _storm_intensity > 0.35 and not anchored:
		heading = wrapf(heading + sin(_bob_time * 3.1) * _storm_intensity * 0.38 * dt, -PI, PI)

	_turn_rate_visual = lerpf(_turn_rate_visual, angle_difference(prev_heading, heading) / maxf(dt, 0.001), 6.0 * dt)

	# Combine regional wind + storm cyclonic gusts
	var wind_vec: Vector2 = wind["dir"] * float(wind["knots"]) + Vector2(storm_info.get("wind_add_knots", Vector2.ZERO))
	var total_wind_knots := clampf(wind_vec.length(), 3.0, 42.0)
	var eff_wind_dir := wind_vec.normalized() if wind_vec.length() > 0.1 else Vector2(wind["dir"])

	var forward := Vector2(cos(heading), sin(heading))
	var dot_w := clampf(forward.dot(eff_wind_dir), -1.0, 1.0)
	var rel_deg := rad_to_deg(acos(dot_w)) # 0 = downwind, 180 = headwind

	var polar := _compute_polar_efficiency(String(ship["id"]), rel_deg)
	var sail_eff: float = polar["eff"]
	in_irons_luff = float(polar["luff"])

	# Crew morale & hull integrity affect sailing efficiency
	var crew_factor := clampf(0.55 + (morale / 100.0) * 0.45, 0.55, 1.0)
	var hull_factor := clampf(0.65 + (hull_hp / maxf(hull_max, 1.0)) * 0.35, 0.65, 1.0)

	if anchored:
		point_of_sail = "REEFED / ANCHORED" if _storm_intensity > 0.25 else "ANCHORED"
		sail_eff = 0.0
		in_irons_luff = 0.0
	else:
		point_of_sail = String(polar["label"])

	# Storm hull battering: reefing sails (Space) protects 80% of hull damage! Ship + Navigator storm_resist further cuts damage!
	storm_warning = ""
	if _storm_intensity > 0.36:
		var total_resist := clampf(float(ship.get("storm_resist", 0.0)) + storm_resist_bonus, 0.0, 0.78)
		var dmg_rate := (_storm_intensity - 0.32) * (1.2 if anchored else 6.8) * (1.0 - total_resist * 0.65) * speed_multiplier
		hull_hp = maxf(0.0, hull_hp - dmg_rate * dt)
		morale = maxf(5.0, morale - _storm_intensity * (0.4 if anchored else 1.8) * dt * speed_multiplier)
		storm_warning = "%s! %s" % [
			String(storm_info.get("name", "Storm")),
			"Sails reefed — riding out the gale." if anchored else "Press [Space] to reef sails & protect hull!"
		]
		if hull_hp <= 0.0:
			hull_sunk.emit()
			return

	# Base speed through water + real ocean current vector (leeway & slingshot!)
	var wind_power := clampf(0.52 + (total_wind_knots / 18.0) * 0.68, 0.45, 1.55)
	var water_speed_px := (82.0 + stat_speed * 16.5) * sail_eff * wind_power * crew_factor * hull_factor * (1.0 + speed_bonus)
	sail_knots = water_speed_px / 18.0

	# Current pushes hull even when anchored (reduced by anchor drag)
	var cur_pull := current_vec * (0.18 if anchored else 1.0)
	var target_vel := (forward * water_speed_px + cur_pull) * speed_multiplier

	var accel := 2.2 if not anchored else 3.6
	velocity = velocity.lerp(target_vel, clampf(accel * dt, 0.0, 1.0))

	# Move with smooth tangential coastal slide collision
	var step := velocity * dt
	var next_pos := position + step
	if world_data.is_navigable(next_pos):
		position = next_pos
	else:
		var try_x := Vector2(position.x + step.x, position.y)
		var try_y := Vector2(position.x, position.y + step.y)
		if world_data.is_navigable(try_x):
			position = try_x
			velocity.y *= 0.2
		elif world_data.is_navigable(try_y):
			position = try_y
			velocity.x *= 0.2
		else:
			var eps := 28.0
			var gx := world_data.sample_elevation(position + Vector2(eps, 0)) - world_data.sample_elevation(position - Vector2(eps, 0))
			var gy := world_data.sample_elevation(position + Vector2(0, eps)) - world_data.sample_elevation(position - Vector2(0, eps))
			var seaward := Vector2(-gx, -gy)
			if seaward.length() > 0.0001:
				var nudged := position + seaward.normalized() * 24.0 * dt
				if world_data.is_navigable(nudged):
					position = nudged
			velocity *= 0.35

	current_knots = (velocity.length() / maxf(speed_multiplier, 0.01)) / 18.0

	# Visual bobbing (intensifies in storms!), heel tilt, and In-Irons sail luff flutter!
	var bob_amp := 2.4 + _storm_intensity * 4.2
	var luff_jiggle := sin(_bob_time * 28.0) * 1.4 * in_irons_luff
	_sprite.position = Vector2(luff_jiggle, sin(_bob_time * (2.8 + _storm_intensity * 2.4)) * bob_amp)
	_sprite.rotation = clampf(_turn_rate_visual * 0.045, -0.11, 0.11) + sin(_bob_time * 2.1) * (0.025 + _storm_intensity * 0.08)
	var dim := maxf(_night_factor * 0.65, _storm_intensity * 0.40)
	_sprite.modulate = Color(1.12, 1.09, 1.03).lerp(Color(0.58, 0.65, 0.80), dim)

	_update_facing_sprite()
	_update_wake(dt, forward)
	queue_redraw()

func _update_facing_sprite() -> void:
	var s := get_current_ship()
	var sdir: String = s["sprite_dir"]
	var frames: Array = _ship_textures.get(sdir, [])
	if frames.size() != 8:
		return
	var sector := posmod(int(round(heading / (PI * 0.25))), 8)
	var facing_idx := posmod(sector - 1, 8)
	_sprite.texture = frames[facing_idx]
	_shadow_sprite.texture = frames[facing_idx]

func _update_wake(dt: float, forward: Vector2) -> void:
	_wake_emit_accum += dt
	var speed_norm := clampf(current_knots / 10.0, 0.0, 1.4)
	if _wake_emit_accum >= 0.05 and speed_norm > 0.12:
		_wake_emit_accum = 0.0
		var stern := position - forward * 16.0 + Vector2(0, 8)
		var perp := Vector2(-forward.y, forward.x)
		_wake_points.append({
			"center": stern,
			"perp": perp,
			"age": 0.0,
			"spread": 5.5,
			"wobble": sin(_bob_time * 5.3) * 2.4,
		})
		if _wake_points.size() > 26:
			_wake_points.pop_front()

	var alive: Array[Dictionary] = []
	for wp in _wake_points:
		wp["age"] = float(wp["age"]) + dt
		wp["spread"] = float(wp["spread"]) + dt * (11.0 + speed_norm * 7.5)
		if float(wp["age"]) < 1.35:
			alive.append(wp)
	_wake_points = alive

	var c_pts := PackedVector2Array()
	var l_pts := PackedVector2Array()
	var r_pts := PackedVector2Array()
	for wp in _wake_points:
		var c: Vector2 = wp["center"]
		var p: Vector2 = wp["perp"]
		var sp: float = wp["spread"]
		var wob: float = wp["wobble"]
		c_pts.append(c + p * (wob * 0.35))
		l_pts.append(c + p * (sp + wob))
		r_pts.append(c - p * (sp - wob))
	_wake_center.points = c_pts
	_wake_left.points = l_pts
	_wake_right.points = r_pts

func _draw() -> void:
	for i in range(0, _wake_points.size(), 2):
		var wp: Dictionary = _wake_points[i]
		var age: float = wp["age"]
		var alpha := clampf((1.0 - age / 1.35) * 0.42, 0.0, 0.42)
		var local_c: Vector2 = wp["center"] - position
		var p: Vector2 = wp["perp"]
		var sp: float = wp["spread"]
		var r := 2.4 + age * 2.2
		var foam := Color(0.94, 0.98, 0.99, alpha)
		draw_circle(local_c + p * (sp * 0.85), r, foam)
		draw_circle(local_c - p * (sp * 0.85), r, foam)

	var lantern := maxf(_night_factor, _storm_intensity * 0.65)
	if lantern > 0.15:
		draw_circle(Vector2(0, -10), 4.0, Color(1.0, 0.90, 0.56, 0.85 * lantern))
