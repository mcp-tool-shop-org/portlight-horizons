class_name NavalDuel
extends Node2D

# Milestone 5: Tactical 2.5D Wind-Aware Naval Broadside & Boarding Duel!
# Sail against corsairs on an open battle sea: cross their T, unleash port/starboard
# cannon volleys with smoke & splashes, grapple to board at close quarters, or slip away!

signal duel_finished(result: Dictionary)

const ARENA_W := 1280.0
const ARENA_H := 720.0
const RELOAD_PLAYER := 2.4
const RELOAD_ENEMY := 3.3

var economy: EconomyManager
var player_ship: ShipController
var active: bool = false

var _time: float = 0.0
var _wind_angle: float = 0.35
var _wind_knots: float = 14.0
var _camera: Camera2D
var _sea_rect: ColorRect
var _sea_mat: ShaderMaterial
var _ship_textures: Dictionary = {}
var _p_wake: Array[Vector2] = []
var _e_wake: Array[Vector2] = []
var _wake_accum: float = 0.0
var _rng := RandomNumberGenerator.new()

# Player battle vessel
var _p_pos: Vector2 = Vector2(360.0, 420.0)
var _p_heading: float = -0.15
var _p_speed: float = 80.0
var _p_reload: float = 0.6
var _p_cannons: int = 6
var _p_sprite: Sprite2D

# Enemy corsair vessel
var _e_vessel: Dictionary = {}
var _e_pos: Vector2 = Vector2(920.0, 300.0)
var _e_heading: float = PI - 0.15
var _e_hp: float = 90.0
var _e_hp_max: float = 90.0
var _e_crew: int = 18
var _e_power: int = 2
var _e_reload: float = 1.6
var _e_sprite: Sprite2D

# Projectiles, smoke clouds, water plumes & wood splinters
var _balls: Array[Dictionary] = []
var _fx: Array[Dictionary] = []
var _banner_msg: String = ""
var _banner_timer: float = 0.0
var _ending: bool = false
var _end_timer: float = 0.0
var _pending_result: Dictionary = {}
var _taunt_counter: int = 0

var _hud_layer: CanvasLayer
var _hud_draw: Control

func setup(p_economy: EconomyManager, p_ship: ShipController) -> void:
	economy = p_economy
	player_ship = p_ship
	visible = false

	for sdir in ["ship_sloop", "ship_cutter", "ship_brigantine", "ship_galleon"]:
		var frames: Array[Texture2D] = []
		for i in range(8):
			frames.append(load("res://assets/ships/%s/%s_f%d.png" % [sdir, sdir, i]) as Texture2D)
		_ship_textures[sdir] = frames

	_sea_rect = ColorRect.new()
	_sea_rect.position = Vector2.ZERO
	_sea_rect.size = Vector2(ARENA_W, ARENA_H)
	_sea_rect.z_index = -2
	_sea_mat = ShaderMaterial.new()
	_sea_mat.shader = load("res://shaders/battle_sea.gdshader")
	_sea_rect.material = _sea_mat
	add_child(_sea_rect)

	_p_sprite = Sprite2D.new()
	_p_sprite.z_index = 8
	_p_sprite.scale = Vector2(1.25, 1.25)
	_p_sprite.offset = Vector2(0, -18)
	add_child(_p_sprite)

	_e_sprite = Sprite2D.new()
	_e_sprite.z_index = 8
	_e_sprite.scale = Vector2(1.20, 1.20)
	_e_sprite.offset = Vector2(0, -18)
	_e_sprite.modulate = Color(1.05, 0.72, 0.68)
	add_child(_e_sprite)

	_camera = Camera2D.new()
	_camera.enabled = false
	_camera.position = Vector2(ARENA_W * 0.5, ARENA_H * 0.5)
	add_child(_camera)

	_hud_layer = CanvasLayer.new()
	_hud_layer.layer = 22
	_hud_layer.visible = false
	add_child(_hud_layer)

	_hud_draw = _DuelHudCanvas.new(self)
	_hud_draw.set_anchors_preset(Control.PRESET_FULL_RECT)
	_hud_draw.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_hud_layer.add_child(_hud_draw)

func start_duel(vessel: Dictionary, wind_angle: float, wind_knots: float) -> void:
	_rng.randomize()
	_e_vessel = vessel
	_wind_angle = wind_angle
	_wind_knots = clampf(wind_knots, 6.0, 28.0)
	active = true
	visible = true
	_ending = false
	_end_timer = 0.0
	_pending_result = {}
	_hud_layer.visible = true
	_camera.enabled = true
	_camera.make_current()

	_p_pos = Vector2(310.0, 440.0)
	_p_heading = -0.18
	_p_reload = 0.4
	_p_cannons = maxi(2, economy.get_effective_cannons(player_ship.get_current_ship()))

	_e_power = int(vessel.get("power", 2))
	_e_hp_max = float(65 + _e_power * 35)
	_e_hp = _e_hp_max
	_e_crew = 12 + _e_power * 7
	_e_pos = Vector2(960.0, 280.0)
	_e_heading = PI - 0.18
	_e_reload = 1.8

	_balls.clear()
	_fx.clear()
	_p_wake.clear()
	_e_wake.clear()
	_wake_accum = 0.0
	_taunt_counter = 0
	var hail := CanonFlavor.corsair_line(CanonFlavor.corsair_id_for_vessel(vessel), "parley", _e_power)
	if hail.is_empty():
		_show_banner("CLEAR FOR ACTION! %s closes to port — [Space] Broadside · [B] Board!" % String(vessel.get("name", "Corsair")), 3.6)
	else:
		_show_banner("\"%s\"  ·  [Space] Broadside · [B] Board!" % hail, 4.4)
	_update_sprites()
	queue_redraw()
	_hud_draw.queue_redraw()

func exit_duel() -> void:
	active = false
	visible = false
	_hud_layer.visible = false
	_camera.enabled = false

func _show_banner(msg: String, dur: float = 2.6) -> void:
	_banner_msg = msg
	_banner_timer = dur

func handle_duel_input(event: InputEvent) -> bool:
	if not active or _ending:
		return false
	if event is InputEventMouseButton:
		var mb := event as InputEventMouseButton
		if mb.button_index == MOUSE_BUTTON_LEFT and mb.pressed:
			_fire_player_broadside()
			return true
	elif event is InputEventKey:
		var ke := event as InputEventKey
		if ke.pressed and not ke.echo:
			match ke.keycode:
				KEY_SPACE:
					_fire_player_broadside()
					return true
				KEY_B:
					_attempt_boarding()
					return true
				KEY_F, KEY_ESCAPE:
					_finish_duel("fled", "Cut away under smoke — slipped clear of %s!" % String(_e_vessel.get("name", "Corsair")))
					return true
	return false

func _fire_player_broadside() -> void:
	if _p_reload > 0.0 or _ending:
		return
	_p_reload = RELOAD_PLAYER
	var fwd := Vector2(cos(_p_heading), sin(_p_heading))
	var right := Vector2(-fwd.y, fwd.x)
	var to_enemy := _e_pos - _p_pos
	var side_sign := 1.0 if to_enemy.dot(right) >= 0.0 else -1.0
	var fire_dir := (right * side_sign).normalized()

	var volleys := clampi(int(ceil(float(_p_cannons) * 0.5)), 2, 6)
	var per_ball_dmg := (7.5 + float(_p_cannons) * 0.65) * economy.get_combat_mult()
	for i in range(volleys):
		var spread := (float(i) - float(volleys - 1) * 0.5) * 0.085 + _rng.randf_range(-0.03, 0.03)
		var bdir := fire_dir.rotated(spread)
		var origin := _p_pos + fwd * ((float(i) - float(volleys - 1) * 0.5) * 11.0) + bdir * 16.0
		_balls.append({
			"pos": origin,
			"vel": bdir * _rng.randf_range(390.0, 445.0),
			"from_player": true,
			"dmg": per_ball_dmg,
			"life": 1.15,
		})
		_spawn_smoke(origin, bdir * 35.0, true)

func _fire_enemy_broadside() -> void:
	_e_reload = RELOAD_ENEMY
	_taunt_counter += 1
	if _banner_timer <= 0.0 and (_taunt_counter % 3) == 1:
		var taunt := CanonFlavor.corsair_line(CanonFlavor.corsair_id_for_vessel(_e_vessel), "taunt", int(floor(float(_taunt_counter) / 3.0)))
		if not taunt.is_empty():
			_show_banner("\"%s\"" % taunt, 2.2)
	var fwd := Vector2(cos(_e_heading), sin(_e_heading))
	var right := Vector2(-fwd.y, fwd.x)
	var to_p := _p_pos - _e_pos
	var side_sign := 1.0 if to_p.dot(right) >= 0.0 else -1.0
	var fire_dir := (right * side_sign).normalized()
	var volleys := clampi(1 + _e_power, 2, 4)
	var per_ball_dmg := 5.5 + float(_e_power) * 2.2
	for i in range(volleys):
		var spread := (float(i) - float(volleys - 1) * 0.5) * 0.11 + _rng.randf_range(-0.05, 0.05)
		var bdir := fire_dir.rotated(spread)
		var origin := _e_pos + fwd * ((float(i) - float(volleys - 1) * 0.5) * 10.0) + bdir * 16.0
		_balls.append({
			"pos": origin,
			"vel": bdir * _rng.randf_range(330.0, 380.0),
			"from_player": false,
			"dmg": per_ball_dmg,
			"life": 1.15,
		})
		_spawn_smoke(origin, bdir * 30.0, true)

func _attempt_boarding() -> void:
	if _p_pos.distance_to(_e_pos) > 145.0:
		_show_banner("Close within 145 yards to throw grappling hooks!", 2.0)
		return
	var p_str := (float(player_ship.crew) * (0.55 + player_ship.morale / 200.0) + float(_p_cannons) * 0.9) * economy.get_combat_mult()
	var e_str := float(_e_crew) * (0.45 + 0.55 * (_e_hp / maxf(_e_hp_max, 1.0))) + _rng.randf_range(-3.0, 4.0)
	if p_str >= e_str:
		_finish_duel("victory_board", "Grappled & carried %s's decks! Crew surrenders!" % String(_e_vessel.get("name", "Corsair")))
	else:
		var loss := maxi(1, _e_power)
		player_ship.crew = maxi(4, player_ship.crew - loss)
		player_ship.hull_hp = maxf(6.0, player_ship.hull_hp - 8.0)
		_e_hp = maxf(8.0, _e_hp - 18.0)
		# Push ships slightly apart after bloody skirmish
		var push := (_p_pos - _e_pos).normalized()
		_p_pos += push * 48.0
		_e_pos -= push * 48.0
		_show_banner("Boarding repelled (-%d crew), soften their hull with broadsides first!" % loss, 3.0)

func _finish_duel(outcome: String, msg: String) -> void:
	if _ending:
		return
	_ending = true
	_end_timer = 1.45
	var corsair_pid := CanonFlavor.corsair_id_for_vessel(_e_vessel)
	if outcome == "victory_sink" or outcome == "victory_board":
		var defeat_line := CanonFlavor.corsair_line(corsair_pid, "defeat", _e_power)
		if not defeat_line.is_empty():
			msg = "%s  ·  \"%s\"" % [msg, defeat_line]
	elif outcome == "fled":
		var parting := CanonFlavor.corsair_line(corsair_pid, "taunt", _e_power + 1)
		if not parting.is_empty():
			msg = "%s  ·  \"%s\"" % [msg, parting]
	_show_banner(msg, 2.5)

	var prize_silver := 0
	var prize_fame := 0
	var prize_good := ""
	var prize_qty := 0
	if outcome == "victory_sink" or outcome == "victory_board":
		prize_silver = 110 + _e_power * 65 + (40 if outcome == "victory_board" else 0)
		prize_fame = 24 * _e_power
		var loot_pool := ["rum", "spice", "silk", "weapons", "tea"]
		prize_good = loot_pool[_rng.randi() % loot_pool.size()]
		prize_qty = 2 + _e_power

	_pending_result = {
		"outcome": outcome,
		"message": msg,
		"vessel": _e_vessel,
		"silver": prize_silver,
		"fame": prize_fame,
		"loot_good": prize_good,
		"loot_qty": prize_qty,
	}

func step_duel(dt: float) -> void:
	if not active:
		return
	_time += dt
	if _banner_timer > 0.0:
		_banner_timer = maxf(0.0, _banner_timer - dt)

	if _ending:
		_end_timer -= dt
		_step_fx(dt)
		if _end_timer <= 0.0:
			var res := _pending_result
			exit_duel()
			duel_finished.emit(res)
			return
		queue_redraw()
		_hud_draw.queue_redraw()
		return

	_p_reload = maxf(0.0, _p_reload - dt)
	_e_reload = maxf(0.0, _e_reload - dt)

	var wind_dir := Vector2(cos(_wind_angle), sin(_wind_angle))

	# 1. Player wind-aware steering (A/D turn helm, W/S trim sails)
	var turn := 0.0
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		turn -= 1.0
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		turn += 1.0
	var sail_trim := 1.0
	if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN):
		sail_trim = 0.45
	elif Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP):
		sail_trim = 1.15

	var ship_spd := float(player_ship.get_current_ship().get("speed", 6))
	var turn_rate := clampf(1.5 + (ship_spd - 4.0) * 0.22, 1.35, 2.75)
	_p_heading = wrapf(_p_heading + turn * turn_rate * dt, -PI, PI)

	var p_fwd := Vector2(cos(_p_heading), sin(_p_heading))
	var p_wind_eff := clampf(0.45 + (p_fwd.dot(wind_dir) * 0.5 + 0.5) * 0.80, 0.38, 1.32)
	_p_speed = (62.0 + ship_spd * 12.0) * p_wind_eff * sail_trim * (1.0 + economy.get_speed_bonus())
	_p_pos += p_fwd * _p_speed * dt
	_p_pos.x = clampf(_p_pos.x, 55.0, ARENA_W - 55.0)
	_p_pos.y = clampf(_p_pos.y, 75.0, ARENA_H - 65.0)

	# 2. Corsair Tactical AI: circles to bring broadside to bear around 210px orbit!
	var to_p := _p_pos - _e_pos
	var dist := to_p.length()
	var desired_ang := to_p.angle()
	if dist < 240.0:
		# Orbit broadside!
		desired_ang = to_p.angle() + PI * 0.44
	var e_diff := angle_difference(_e_heading, desired_ang)
	_e_heading = wrapf(_e_heading + clampf(e_diff, -1.65 * dt, 1.65 * dt), -PI, PI)
	var e_fwd := Vector2(cos(_e_heading), sin(_e_heading))
	var e_wind_eff := clampf(0.45 + (e_fwd.dot(wind_dir) * 0.5 + 0.5) * 0.78, 0.40, 1.25)
	var e_spd := (84.0 + float(_e_power) * 10.0) * e_wind_eff
	_e_pos += e_fwd * e_spd * dt
	_e_pos.x = clampf(_e_pos.x, 75.0, ARENA_W - 75.0)
	_e_pos.y = clampf(_e_pos.y, 85.0, ARENA_H - 75.0)

	# Fire enemy broadside if aligned roughly perpendicular within 390px!
	if _e_reload <= 0.0 and dist < 390.0:
		var e_right := Vector2(-e_fwd.y, e_fwd.x)
		if absf(to_p.normalized().dot(e_right)) > 0.62:
			_fire_enemy_broadside()

	# 3. Step iron cannonballs & hit detection
	var alive_balls: Array[Dictionary] = []
	for b in _balls:
		b["life"] = float(b["life"]) - dt
		if float(b["life"]) <= 0.0:
			_spawn_splash(Vector2(b["pos"]))
			continue
		var bp: Vector2 = Vector2(b["pos"]) + Vector2(b["vel"]) * dt
		b["pos"] = bp
		if bool(b["from_player"]):
			if bp.distance_to(_e_pos) < 34.0:
				_e_hp = maxf(0.0, _e_hp - float(b["dmg"]))
				_spawn_hit(bp)
				if _e_hp <= 0.0:
					_finish_duel("victory_sink", "%s struck her colours & sank beneath the waves!" % String(_e_vessel.get("name", "Corsair")))
				continue
		else:
			if bp.distance_to(_p_pos) < 32.0:
				player_ship.hull_hp = maxf(0.0, player_ship.hull_hp - float(b["dmg"]))
				_spawn_hit(bp)
				if player_ship.hull_hp <= 5.0:
					player_ship.hull_hp = 5.0
					_finish_duel("defeat", "Hull critically holed — broke away through the cannon smoke!")
				continue
		alive_balls.append(b)
	_balls = alive_balls

	_step_fx(dt)
	_wake_accum += dt
	if _wake_accum >= 0.06:
		_wake_accum = 0.0
		_p_wake.append(_p_pos - p_fwd * 18.0 + Vector2(0, 6))
		if _p_wake.size() > 20:
			_p_wake.pop_front()
		_e_wake.append(_e_pos - e_fwd * 18.0 + Vector2(0, 6))
		if _e_wake.size() > 20:
			_e_wake.pop_front()
	if _sea_mat != null:
		_sea_mat.set_shader_parameter("time_sec", _time)
		_sea_mat.set_shader_parameter("wind_dir", wind_dir)
		_sea_mat.set_shader_parameter("wind_strength", clampf((_wind_knots - 4.0) / 22.0, 0.2, 1.0))
	_update_sprites()
	queue_redraw()
	_hud_draw.queue_redraw()

func _spawn_smoke(pos: Vector2, vel: Vector2, flash: bool) -> void:
	_fx.append({"kind": "smoke", "pos": pos, "vel": vel, "age": 0.0, "max_age": 0.75, "r": 12.0})
	if flash:
		_fx.append({"kind": "flash", "pos": pos, "vel": Vector2.ZERO, "age": 0.0, "max_age": 0.16, "r": 16.0})

func _spawn_splash(pos: Vector2) -> void:
	_fx.append({"kind": "splash", "pos": pos, "vel": Vector2.ZERO, "age": 0.0, "max_age": 0.55, "r": 14.0})

func _spawn_hit(pos: Vector2) -> void:
	_fx.append({"kind": "hit", "pos": pos, "vel": Vector2.ZERO, "age": 0.0, "max_age": 0.42, "r": 18.0})
	_spawn_smoke(pos, Vector2(0, -18), false)

func _step_fx(dt: float) -> void:
	var kept: Array[Dictionary] = []
	for f in _fx:
		f["age"] = float(f["age"]) + dt
		f["pos"] = Vector2(f["pos"]) + Vector2(f["vel"]) * dt
		if float(f["age"]) < float(f["max_age"]):
			kept.append(f)
	_fx = kept

func _update_sprites() -> void:
	var p_sdir: String = String(player_ship.get_current_ship().get("sprite_dir", "ship_brigantine"))
	var p_frames: Array = _ship_textures.get(p_sdir, [])
	if p_frames.size() == 8:
		var sec := posmod(int(round(_p_heading / (PI * 0.25))), 8)
		_p_sprite.texture = p_frames[posmod(sec - 1, 8)]
	_p_sprite.position = _p_pos + Vector2(0, sin(_time * 3.1) * 2.5)

	var e_sdir: String = String(_e_vessel.get("sdir", "ship_cutter"))
	var e_frames: Array = _ship_textures.get(e_sdir, [])
	if e_frames.size() == 8:
		var esec := posmod(int(round(_e_heading / (PI * 0.25))), 8)
		_e_sprite.texture = e_frames[posmod(esec - 1, 8)]
	_e_sprite.position = _e_pos + Vector2(0, sin(_time * 2.9 + 1.4) * 2.5)

func _draw() -> void:
	if not active:
		return
	# 1. Ship wakes foaming across the painterly shader ocean!
	var wakes: Array[Array] = [_p_wake, _e_wake]
	for wk_arr in wakes:
		var n: int = wk_arr.size()
		for i in range(n):
			var frac: float = float(i + 1) / float(maxi(1, n))
			var r: float = 2.0 + (1.0 - frac) * 6.5
			draw_circle(wk_arr[i], r, Color(0.88, 0.95, 0.96, frac * 0.30))

	# 2. Player Port & Starboard Broadside Firing Arcs (bright golden when guns loaded!)
	var p_fwd := Vector2(cos(_p_heading), sin(_p_heading))
	var p_right := Vector2(-p_fwd.y, p_fwd.x)
	var arc_col := Color(0.98, 0.82, 0.38, 0.22) if _p_reload <= 0.01 else Color(0.65, 0.65, 0.68, 0.08)
	var sides: Array[float] = [-1.0, 1.0]
	for side in sides:
		var mid_a: float = (p_right * side).angle()
		draw_arc(_p_pos, 260.0, mid_a - 0.34, mid_a + 0.34, 16, arc_col, 2.0, true)
		draw_line(_p_pos + Vector2(cos(mid_a - 0.34), sin(mid_a - 0.34)) * 40.0, _p_pos + Vector2(cos(mid_a - 0.34), sin(mid_a - 0.34)) * 260.0, arc_col, 1.2)
		draw_line(_p_pos + Vector2(cos(mid_a + 0.34), sin(mid_a + 0.34)) * 40.0, _p_pos + Vector2(cos(mid_a + 0.34), sin(mid_a + 0.34)) * 260.0, arc_col, 1.2)

	# Grapple ring when close to enemy!
	if _p_pos.distance_to(_e_pos) <= 145.0:
		draw_line(_p_pos, _e_pos, Color(0.98, 0.84, 0.36, 0.55), 2.0)

	# 3. Iron Cannonballs
	for b in _balls:
		var bp: Vector2 = b["pos"]
		draw_circle(bp, 4.5, Color(0.12, 0.12, 0.14))
		draw_circle(bp - Vector2(b["vel"]).normalized() * 6.0, 3.0, Color(0.95, 0.72, 0.32, 0.55))

	# 4. Smoke, Muzzle Flashes, Splashes & Wood Splinters
	for f in _fx:
		var prog := clampf(float(f["age"]) / maxf(float(f["max_age"]), 0.01), 0.0, 1.0)
		var fp: Vector2 = f["pos"]
		var r := float(f["r"])
		match String(f["kind"]):
			"smoke":
				draw_circle(fp, r * (0.7 + prog * 1.4), Color(0.86, 0.85, 0.80, (1.0 - prog) * 0.45))
			"flash":
				draw_circle(fp, r * (1.0 - prog * 0.4), Color(1.0, 0.76, 0.24, (1.0 - prog) * 0.90))
			"splash":
				draw_arc(fp, r * (0.5 + prog * 1.6), 0.0, TAU, 18, Color(0.88, 0.96, 0.98, (1.0 - prog) * 0.65), 2.2, true)
			"hit":
				draw_circle(fp, r * (0.8 + prog * 0.5), Color(1.0, 0.48, 0.18, (1.0 - prog) * 0.85))
				draw_arc(fp, r * (1.0 + prog), 0.0, TAU, 16, Color(0.98, 0.84, 0.36, (1.0 - prog) * 0.75), 2.0, true)

class _DuelHudCanvas extends Control:
	var duel: NavalDuel
	func _init(p_duel: NavalDuel) -> void:
		duel = p_duel

	func _draw_bar(pos: Vector2, sz: Vector2, frac: float, col: Color) -> void:
		draw_rect(Rect2(pos, sz), Color(0.06, 0.06, 0.07, 0.9), true)
		draw_rect(Rect2(pos, Vector2(sz.x * clampf(frac, 0.0, 1.0), sz.y)), col, true)
		draw_rect(Rect2(pos, sz), Color(0.72, 0.58, 0.32, 0.80), false, 1.2)

	func _draw() -> void:
		if not duel.active:
			return
		var vp := get_viewport_rect().size
		var font := ThemeDB.fallback_font

		# Top-Left: Player Flagship Status & Broadside Reload
		var tl := Rect2(18.0, 18.0, 310.0, 82.0)
		draw_rect(tl, Color(0.09, 0.08, 0.07, 0.88), true)
		draw_rect(tl, Color(0.80, 0.66, 0.34, 0.94), false, 1.8)
		draw_string(font, Vector2(32.0, 40.0), "%s  (%d Guns)" % [String(duel.player_ship.get_current_ship()["name"]), duel._p_cannons], HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color(0.98, 0.93, 0.80))
		_draw_bar(Vector2(32.0, 48.0), Vector2(276.0, 12.0), duel.player_ship.hull_hp / maxf(duel.player_ship.hull_max, 1.0), Color(0.42, 0.80, 0.56))
		var rdy := 1.0 - clampf(duel._p_reload / NavalDuel.RELOAD_PLAYER, 0.0, 1.0)
		var rtxt := "BROADSIDES READY [Space]" if duel._p_reload <= 0.02 else "Reloading Cannon..."
		draw_string(font, Vector2(32.0, 82.0), rtxt, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color(0.98, 0.84, 0.38) if rdy >= 0.99 else Color(0.74, 0.72, 0.66))

		# Top-Right: Corsair Vessel Status
		var tr := Rect2(vp.x - 328.0, 18.0, 310.0, 82.0)
		draw_rect(tr, Color(0.14, 0.07, 0.07, 0.88), true)
		draw_rect(tr, Color(0.90, 0.34, 0.28, 0.94), false, 1.8)
		draw_string(font, Vector2(tr.position.x + 14.0, 40.0), String(duel._e_vessel.get("name", "Corsair")), HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color(1.0, 0.88, 0.84))
		_draw_bar(Vector2(tr.position.x + 14.0, 48.0), Vector2(276.0, 12.0), duel._e_hp / maxf(duel._e_hp_max, 1.0), Color(0.90, 0.30, 0.26))
		var dist_y := int(round(duel._p_pos.distance_to(duel._e_pos)))
		var g_note := "IN GRAPPLE RANGE — Press [B] to Board!" if dist_y <= 145 else "Range: %d yds · Corsair Crew: ~%d" % [dist_y, duel._e_crew]
		draw_string(font, Vector2(tr.position.x + 14.0, 82.0), g_note, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color(0.98, 0.84, 0.38) if dist_y <= 145 else Color(0.86, 0.78, 0.74))

		# Top-Center Wind Rose Compass
		var wc := Vector2(vp.x * 0.5, 56.0)
		draw_circle(wc, 30.0, Color(0.09, 0.11, 0.14, 0.88))
		draw_arc(wc, 30.0, 0.0, TAU, 32, Color(0.82, 0.68, 0.36, 0.92), 1.8, true)
		var wd := Vector2(cos(duel._wind_angle), sin(duel._wind_angle))
		var wp := Vector2(-wd.y, wd.x)
		draw_line(wc - wd * 16.0, wc + wd * 18.0, Color(0.98, 0.82, 0.36), 2.5, true)
		draw_colored_polygon(PackedVector2Array([wc + wd * 22.0, wc + wd * 12.0 + wp * 5.0, wc + wd * 12.0 - wp * 5.0]), Color(0.98, 0.82, 0.36))
		draw_string(font, wc + Vector2(-28.0, 44.0), "WIND %.0fkn" % duel._wind_knots, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(0.95, 0.84, 0.52))

		# Action Toast Banner
		if duel._banner_timer > 0.0 and not duel._banner_msg.is_empty():
			var bsz := font.get_string_size(duel._banner_msg, HORIZONTAL_ALIGNMENT_CENTER, -1, 15)
			var br := Rect2((vp.x - bsz.x - 32.0) * 0.5, 114.0, bsz.x + 32.0, 32.0)
			draw_rect(br, Color(0.14, 0.09, 0.07, 0.92), true)
			draw_rect(br, Color(0.96, 0.78, 0.36, 0.95), false, 1.8)
			draw_string(font, Vector2(br.position.x + 16.0, br.position.y + 21.0), duel._banner_msg, HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color(0.99, 0.95, 0.82))

		# Bottom Controls Bar
		var hint := "A/D: Turn Helm  ·  W/S: Full/Half Sails  ·  Space / Click: Fire Broadside  ·  B: Grapple & Board (<145 yds)  ·  F / Esc: Break Contact"
		var hsz := font.get_string_size(hint, HORIZONTAL_ALIGNMENT_CENTER, -1, 12)
		var hr := Rect2((vp.x - hsz.x - 28.0) * 0.5, vp.y - 40.0, hsz.x + 28.0, 26.0)
		draw_rect(hr, Color(0.09, 0.08, 0.07, 0.88), true)
		draw_rect(hr, Color(0.76, 0.62, 0.34, 0.88), false, 1.4)
		draw_string(font, Vector2(hr.position.x + 14.0, hr.position.y + 17.5), hint, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color(0.95, 0.91, 0.78))
