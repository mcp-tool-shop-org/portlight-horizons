class_name AiFleet
extends Node2D

signal pirate_spotted(vessel_name: String)
signal pirate_intercepted(vessel: Dictionary)

var world_data: WorldMapData
var _ship_textures: Dictionary = {}
var _vessels: Array[Dictionary] = []
var _time: float = 0.0
var chase_alert_active: bool = false
var chasing_name: String = ""
var _had_visible_draw: bool = false

func setup(p_world: WorldMapData) -> void:
	world_data = p_world
	for sdir in ["ship_sloop", "ship_cutter", "ship_brigantine", "ship_galleon"]:
		var frames: Array[Texture2D] = []
		for i in range(8):
			frames.append(load("res://assets/ships/%s/%s_f%d.png" % [sdir, sdir, i]) as Texture2D)
		_ship_textures[sdir] = frames

	# 12 Friendly Merchants + 7 Actively Hunting Corsairs patrolling straits & trade lanes!
	# [port_a, port_b, sprite_dir, is_corsair, base_speed, display_name, power]
	var fleet_specs := [
		# Friendly Traders
		["porto_novo", "al_manar", "ship_brigantine", false, 88.0, "Levant Merchant", 1],
		["silva_bay", "porto_novo", "ship_sloop", false, 102.0, "Timber Coaster", 1],
		["ironhaven", "thornport", "ship_brigantine", false, 92.0, "Iron Guild Convoy", 2],
		["stormwall", "sun_harbor", "ship_galleon", false, 80.0, "Atlantic Indiaman", 3],
		["sun_harbor", "iron_point", "ship_sloop", false, 98.0, "Gold Coast Trader", 1],
		["palm_cove", "pearl_shallows", "ship_cutter", false, 104.0, "Pearl Lugger", 1],
		["al_manar", "jade_port", "ship_galleon", false, 84.0, "Spice Carrack", 3],
		["crosswind_isle", "jade_port", "ship_brigantine", false, 92.0, "Free Port Trader", 2],
		["monsoon_reach", "silk_haven", "ship_galleon", false, 82.0, "Silk Treasure Ship", 3],
		["spice_narrows", "coral_throne", "ship_brigantine", false, 90.0, "Reef Merchant", 2],
		["ember_isle", "typhoon_anchorage", "ship_cutter", false, 98.0, "Obsidian Runner", 1],
		["thornport", "silva_bay", "ship_sloop", false, 96.0, "Channel Packet", 1],
		# Hunting Pirates / Corsairs (patrol dangerous straits and actively give chase!)
		["corsairs_rest", "al_manar", "ship_cutter", true, 104.0, "Scarlet Ana — Crimson Tide", 2, "pirate_scarlet_ana"],
		["corsairs_rest", "silva_bay", "ship_sloop", true, 108.0, "Barbary Xebec", 1, "pirate_scarlet_ana"],
		["stormwall", "thornport", "ship_brigantine", true, 96.0, "Sergeant Kruze — Iron Wolves", 2, "pirate_sergeant_kruze"],
		["sun_harbor", "palm_cove", "ship_cutter", true, 105.0, "Gold Coast Privateer", 2, "pirate_old_coral"],
		["iron_point", "crosswind_isle", "ship_brigantine", true, 98.0, "Black Flag Brig", 3, "pirate_sergeant_kruze"],
		["spice_narrows", "monsoon_reach", "ship_cutter", true, 106.0, "Typhoon Mei — Monsoon Syndicate", 3, "pirate_typhoon_mei"],
		["ember_isle", "coral_throne", "ship_brigantine", true, 100.0, "Old Coral — Deep Reef", 3, "pirate_old_coral"],
	]

	for idx in range(fleet_specs.size()):
		var spec: Array = fleet_specs[idx]
		var pa := world_data.get_port_by_id(spec[0])
		var pb := world_data.get_port_by_id(spec[1])
		if pa.is_empty() or pb.is_empty():
			continue
		var path := world_data.find_water_path(pa["dock_pos"], pb["dock_pos"])
		if path.size() < 2:
			continue

		var spr := Sprite2D.new()
		spr.scale = Vector2(0.84, 0.84)
		spr.offset = Vector2(0, -16)
		add_child(spr)

		var frac := 0.28 + 0.19 * float(idx % 3)
		var start_wp := clampi(int(floor(float(path.size()) * frac)), 0, path.size() - 1)
		spr.position = path[start_wp]

		_vessels.append({
			"sprite": spr,
			"sdir": String(spec[2]),
			"corsair": bool(spec[3]),
			"base_speed": float(spec[4]),
			"name": String(spec[5]),
			"power": int(spec[6]),
			"portrait_id": String(spec[7]) if spec.size() > 7 else "npc_harbour_master",
			"path": path,
			"wp_idx": mini(start_wp + 1, path.size() - 1),
			"dir_sign": 1,
			"heading": 0.0,
			"phase": float(idx) * 1.3,
			"chasing": false,
			"cooldown": 0.0,
		})

func set_vessel_cooldown(vessel: Dictionary, seconds: float) -> void:
	vessel["cooldown"] = seconds
	vessel["chasing"] = false

func step_fleet(dt: float, speed_mult: float, night_factor: float, fog_img: Image, player_pos: Vector2, player_in_sanctuary: bool, wind: Dictionary, pirate_spot_mult: float = 1.0, view_rect: Rect2 = Rect2()) -> void:
	_time += dt
	var eff_dt := dt * speed_mult
	chase_alert_active = false
	chasing_name = ""
	var use_cull := view_rect.has_area()
	var any_visible := false

	var wind_dir: Vector2 = wind["dir"]

	for v in _vessels:
		var spr: Sprite2D = v["sprite"]
		var is_corsair: bool = v["corsair"]
		if float(v["cooldown"]) > 0.0:
			v["cooldown"] = maxf(0.0, float(v["cooldown"]) - dt)

		var dist_player := spr.position.distance_to(player_pos)
		var was_chasing: bool = v["chasing"]

		# Corsair pursuit AI: spots player within 620px * stealth outside harbour sanctuary!
		if is_corsair and float(v["cooldown"]) <= 0.0 and not player_in_sanctuary:
			if dist_player < 620.0 * pirate_spot_mult:
				v["chasing"] = true
			elif dist_player > 980.0:
				v["chasing"] = false
		else:
			v["chasing"] = false

		if bool(v["chasing"]) and not was_chasing:
			pirate_spotted.emit(String(v["name"]))

		var target := Vector2.ZERO
		if bool(v["chasing"]):
			chase_alert_active = true
			chasing_name = String(v["name"])
			target = player_pos
		else:
			var path: PackedVector2Array = v["path"]
			var wp_idx: int = v["wp_idx"]
			target = path[wp_idx]
			if spr.position.distance_to(target) < 42.0:
				wp_idx += int(v["dir_sign"])
				if wp_idx >= path.size():
					v["dir_sign"] = -1
					wp_idx = maxi(path.size() - 2, 0)
				elif wp_idx < 0:
					v["dir_sign"] = 1
					wp_idx = mini(1, path.size() - 1)
				v["wp_idx"] = wp_idx
				target = path[wp_idx]

		var to_t := target - spr.position
		if to_t.length() > 1.0:
			var desired := to_t.angle()
			var turn_lim := (2.6 if bool(v["chasing"]) else 2.0) * eff_dt
			v["heading"] = wrapf(float(v["heading"]) + clampf(angle_difference(float(v["heading"]), desired), -turn_lim, turn_lim), -PI, PI)
			var fwd := Vector2(cos(float(v["heading"])), sin(float(v["heading"])))
			# AI ships obey wind alignment too — so out-tacking a heavy pirate works!
			var w_align := fwd.dot(wind_dir)
			var w_mult := clampf(0.55 + (w_align * 0.5 + 0.5) * 0.65, 0.52, 1.22)
			var cur_vec := world_data.get_current_at(spr.position) * 0.65
			var spd := float(v["base_speed"]) * w_mult * (1.16 if bool(v["chasing"]) else 1.0)
			var nxt := spr.position + (fwd * spd + cur_vec) * eff_dt
			if world_data.is_navigable(nxt):
				spr.position = nxt
			else:
				# Gently slide around shore
				var alt := spr.position + Vector2(-fwd.y, fwd.x) * spd * 0.5 * eff_dt
				if world_data.is_navigable(alt):
					spr.position = alt

		# Trigger boarding encounter if hunting corsair closes right alongside player!
		if bool(v["chasing"]) and spr.position.distance_to(player_pos) < 64.0:
			pirate_intercepted.emit(v)

		var g := world_data.world_to_grid(spr.position)
		var explored := fog_img.get_pixel(g.x, g.y).r
		var in_view := (not use_cull) or view_rect.has_point(spr.position)
		spr.visible = ((explored > 0.38) or (dist_player < 560.0)) and in_view
		if not spr.visible:
			continue
		any_visible = true

		var sector := posmod(int(round(float(v["heading"]) / (PI * 0.25))), 8)
		var facing_idx := posmod(sector - 1, 8)
		var frames: Array = _ship_textures[v["sdir"]]
		spr.texture = frames[facing_idx]
		spr.offset = Vector2(0, -16.0 + sin(_time * 2.6 + float(v["phase"])) * 2.0)
		var base_tint := Color(1.02, 0.72, 0.68) if is_corsair else Color(1.04, 1.02, 0.96)
		spr.modulate = base_tint.lerp(Color(0.50, 0.56, 0.70), night_factor * 0.65)

	if any_visible or _had_visible_draw:
		_had_visible_draw = any_visible
		queue_redraw()

func _draw() -> void:
	var font := ThemeDB.fallback_font
	for v in _vessels:
		var spr: Sprite2D = v["sprite"]
		if not spr.visible:
			continue
		var fwd := Vector2(cos(float(v["heading"])), sin(float(v["heading"])))
		draw_line(spr.position - fwd * 12.0 + Vector2(0, 6), spr.position - fwd * 36.0 + Vector2(0, 6), Color(0.92, 0.97, 0.96, 0.36), 3.2)
		if bool(v["corsair"]):
			# Crimson pirate pennant & pulsing danger ring when giving chase!
			draw_circle(spr.position + Vector2(0, -30), 4.0, Color(0.92, 0.16, 0.14, 0.96))
			if bool(v["chasing"]):
				var pulse := 0.5 + 0.5 * sin(_time * 7.0)
				draw_arc(spr.position, 32.0 + pulse * 8.0, 0.0, TAU, 28, Color(0.96, 0.22, 0.18, 0.72), 2.2, true)
				var nm: String = v["name"]
				var sz := font.get_string_size(nm, HORIZONTAL_ALIGNMENT_CENTER, -1, 12)
				draw_string(font, spr.position + Vector2(-sz.x * 0.5, -38.0), nm, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color(1.0, 0.52, 0.46))
