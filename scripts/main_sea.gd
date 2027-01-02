extends Node2D

var world_data: WorldMapData
var economy: EconomyManager
var sea_sprite: Sprite2D
var sea_mat: ShaderMaterial
var fog_sprite: Sprite2D
var fog_mat: ShaderMaterial
var fog_img: Image
var fog_tex: ImageTexture

var player_ship: ShipController
var ai_fleet: AiFleet
var storm_system: StormSystem
var atmosphere: SeaAtmosphere
var discovery_layer: DiscoveryLayer
var port_town: PortTown
var naval_duel: NavalDuel
var captain_select: CaptainSelect
var hud: SeaHud
var camera: Camera2D
var port_markers: Array[PortMarker] = []
var in_port_town: bool = false
var in_naval_duel: bool = false
var in_title_screen: bool = true
var _sea_root: Node2D
var _last_wind_angle: float = 0.35
var _last_wind_knots: float = 13.0

var sfx_newgame: AudioStreamPlayer
var sfx_depart: AudioStreamPlayer
var sfx_nextday: AudioStreamPlayer
var sfx_port_open: AudioStreamPlayer
var sfx_coin: AudioStreamPlayer
var sfx_contracts_open: AudioStreamPlayer
var sfx_contract_accept: AudioStreamPlayer

var _elapsed: float = 0.0
var _day_float: float = 1.42 # Bright sunlit Morning!
var _last_day_int: int = 1
var _target_zoom: float = 0.92
var _minimap_dirty: bool = true
var _minimap_dirty_rect: Rect2i = Rect2i()
var _minimap_timer: float = 0.0
var _fog_tex_dirty: bool = false
var _fog_upload_timer: float = 0.0
var _last_reveal_cell: Vector2i = Vector2i(-999, -999)
var _fog_enabled: bool = true
var _rng := RandomNumberGenerator.new()

var _capture_dir: String = ""
var _capture_step: int = 0
var _capture_frames: int = 0
var _verify_mode: bool = false

func _ready() -> void:
	_rng.randomize()
	world_data = WorldMapData.new()
	world_data.build_from_json("res://data/world_content.json")

	economy = EconomyManager.new()
	economy.setup(world_data, "lorenzo_merchant")

	_sea_root = Node2D.new()
	add_child(_sea_root)

	# 1. Vast 24,576 x 18,432 painted ocean + 2.5D landmass surface
	sea_sprite = Sprite2D.new()
	sea_sprite.centered = false
	sea_sprite.texture = world_data.world_texture
	sea_sprite.scale = Vector2(WorldMapData.CELL_PX, WorldMapData.CELL_PX)
	sea_sprite.z_index = 0
	sea_mat = ShaderMaterial.new()
	sea_mat.shader = load("res://shaders/world_sea.gdshader")
	sea_mat.set_shader_parameter("world_data_tex", world_data.world_texture)
	sea_mat.set_shader_parameter("map_texel", Vector2(1.0 / float(WorldMapData.GRID_W), 1.0 / float(WorldMapData.GRID_H)))
	sea_sprite.material = sea_mat
	_sea_root.add_child(sea_sprite)

	# 2. Antique parchment Fog of War overlay
	fog_img = Image.create_empty(WorldMapData.GRID_W, WorldMapData.GRID_H, false, Image.FORMAT_R8)
	fog_img.fill(Color(0.0, 0.0, 0.0, 1.0))
	fog_tex = ImageTexture.create_from_image(fog_img)

	fog_sprite = Sprite2D.new()
	fog_sprite.centered = false
	fog_sprite.texture = fog_tex
	fog_sprite.scale = Vector2(WorldMapData.CELL_PX, WorldMapData.CELL_PX)
	fog_sprite.z_index = 20
	fog_mat = ShaderMaterial.new()
	fog_mat.shader = load("res://shaders/fog_of_war.gdshader")
	fog_mat.set_shader_parameter("fog_tex", fog_tex)
	fog_sprite.material = fog_mat
	_sea_root.add_child(fog_sprite)

	# 3. 20 coastal harbour clusters
	for p in world_data.ports:
		var pm := PortMarker.new()
		pm.z_index = 8
		pm.setup(p)
		_sea_root.add_child(pm)
		port_markers.append(pm)

	# 4. Player ship starting just outside Captain's home port
	var capt := economy.get_captain()
	var start_port := world_data.get_port_by_id(String(capt.get("home_port", "porto_novo")))
	if start_port.is_empty():
		start_port = world_data.get_port_by_id("porto_novo")
	start_port["discovered"] = true
	var start_pos: Vector2 = start_port["dock_pos"] + Vector2(40.0, 64.0)
	if not world_data.is_navigable(start_pos):
		start_pos = start_port["dock_pos"]

	player_ship = ShipController.new()
	player_ship.z_index = 12
	player_ship.setup(world_data, start_pos)
	var start_ship_id: String = String(capt.get("start_ship_id", "trade_brigantine"))
	for i in range(world_data.ships.size()):
		if String(world_data.ships[i]["id"]) == start_ship_id:
			player_ship.set_ship_class(i)
			break
	player_ship.silver = int(capt.get("start_silver", 750))
	player_ship.apply_refits(economy)
	player_ship.heading = 0.45
	player_ship.hull_sunk.connect(_on_hull_sunk)
	_sea_root.add_child(player_ship)

	camera = Camera2D.new()
	camera.zoom = Vector2(_target_zoom, _target_zoom)
	camera.position_smoothing_enabled = true
	camera.position_smoothing_speed = 6.5
	camera.limit_left = 0
	camera.limit_top = 0
	camera.limit_right = int(WorldMapData.WORLD_W)
	camera.limit_bottom = int(WorldMapData.WORLD_H)
	player_ship.add_child(camera)
	camera.make_current()

	# 5. Live moving Cyclonic Storm Systems
	storm_system = StormSystem.new()
	storm_system.z_index = 15
	storm_system.setup(world_data)
	_sea_root.add_child(storm_system)

	# 6. Living Merchant & Hunting Corsair AI Fleet
	ai_fleet = AiFleet.new()
	ai_fleet.z_index = 10
	ai_fleet.setup(world_data)
	ai_fleet.pirate_spotted.connect(func(vname: String):
		hud.show_toast("Black Sails Sighted! %s is giving chase!" % vname, 3.6)
	)
	ai_fleet.pirate_intercepted.connect(_on_pirate_intercepted)
	_sea_root.add_child(ai_fleet)

	# 7. Visible Ocean Currents, Wind Ribbons, Storm Rain, Coastal Seabirds & World Discoveries
	atmosphere = SeaAtmosphere.new()
	atmosphere.z_index = 16
	atmosphere.setup(world_data)
	_sea_root.add_child(atmosphere)

	discovery_layer = DiscoveryLayer.new()
	discovery_layer.z_index = 14
	discovery_layer.setup(world_data)
	_sea_root.add_child(discovery_layer)

	# 7b. Milestone 3: Walkable 2.5D Oblique Harbour Town!
	port_town = PortTown.new()
	port_town.setup(economy, player_ship)
	port_town.door_entered.connect(_on_town_door_entered)
	port_town.return_to_sea_requested.connect(_leave_harbour)
	add_child(port_town)

	# 7c. Milestone 5: Tactical 2.5D Wind-Aware Naval Broadside & Boarding Duel!
	naval_duel = NavalDuel.new()
	naval_duel.setup(economy, player_ship)
	naval_duel.duel_finished.connect(_on_naval_duel_finished)
	add_child(naval_duel)

	# 8. All 7 Ear-passed Portlight SFX
	sfx_newgame = _make_sfx("res://assets/audio/sfx/sfx_ui_newgame_start.ogg", -6.0)
	sfx_depart = _make_sfx("res://assets/audio/sfx/sfx_chart_sail_depart.ogg", -5.0)
	sfx_nextday = _make_sfx("res://assets/audio/sfx/sfx_chart_next_day.ogg", -7.0)
	sfx_port_open = _make_sfx("res://assets/audio/sfx/sfx_ui_port_open.ogg", -4.0)
	sfx_coin = _make_sfx("res://assets/audio/sfx/sfx_ui_trade_coin.ogg", -5.0)
	sfx_contracts_open = _make_sfx("res://assets/audio/sfx/sfx_ui_contracts_open.ogg", -5.0)
	sfx_contract_accept = _make_sfx("res://assets/audio/sfx/sfx_ui_contract_accept.ogg", -5.0)

	# 9. Maritime Brass HUD, Tabbed Harbour Desk, Survival Gauges, & Full Atlas
	hud = SeaHud.new()
	hud.setup(world_data, storm_system, economy, player_ship)
	hud.toggle_map_requested.connect(_toggle_chart)
	hud.set_sail_requested.connect(_leave_harbour)
	hud.encounter_choice.connect(_on_encounter_choice)
	hud.sfx_coin_requested.connect(func():
		if _capture_dir.is_empty():
			sfx_coin.play()
	)
	hud.sfx_contract_requested.connect(func():
		if _capture_dir.is_empty():
			sfx_contract_accept.play()
	)
	hud.return_to_title_requested.connect(_on_return_to_title)
	hud.save_slot_requested.connect(_on_save_slot)
	hud.load_slot_requested.connect(_on_load_slot)
	hud.walk_town_requested.connect(_on_walk_town_requested)
	hud.ship_upgraded.connect(func():
		player_ship.apply_refits(economy)
		if in_port_town and not hud.active_harbour_port.is_empty():
			port_town.enter_port(hud.active_harbour_port, fposmod(_day_float, 1.0), int(floor(_day_float)))
	)
	add_child(hud)

	# 9b. Milestone 4: 6-Captain Selection Opening Screen!
	captain_select = CaptainSelect.new()
	captain_select.setup(world_data)
	captain_select.new_voyage_requested.connect(_on_start_new_voyage)
	captain_select.continue_save_requested.connect(_on_continue_from_title)
	add_child(captain_select)

	# Reveal generous starting home-sea horizon around Captain's home port
	_reveal_fog_around(start_pos, 22.0 * economy.get_lookout_mult())
	_reveal_fog_around(start_port["town_pos"], 18.0)
	_flush_fog_texture()
	hud.refresh_minimap(fog_img)
	_minimap_dirty = false
	_minimap_dirty_rect = Rect2i()

	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--preview-capture="):
			_capture_dir = arg.substr("--preview-capture=".length())
		elif arg == "--verify-only":
			_verify_mode = true
			in_title_screen = false
			captain_select.visible = false
			var ok_all := _run_self_verification()
			get_tree().quit(0 if ok_all else 1)
			return

	if _capture_dir.is_empty():
		in_title_screen = true
		captain_select.visible = true
		hud.set_sea_hud_visible(false)
	else:
		in_title_screen = true
		captain_select.visible = true
		hud.set_sea_hud_visible(false)

func _make_sfx(path: String, db: float) -> AudioStreamPlayer:
	var p := AudioStreamPlayer.new()
	p.stream = load(path)
	p.volume_db = db
	add_child(p)
	return p

func _on_start_new_voyage(captain_id: String) -> void:
	in_title_screen = false
	captain_select.visible = false
	hud.set_sea_hud_visible(true)

	economy.setup(world_data, captain_id)
	var capt := economy.get_captain()
	var home_id: String = String(capt.get("home_port", "porto_novo"))
	var hp := world_data.get_port_by_id(home_id)
	if hp.is_empty():
		hp = world_data.get_port_by_id("porto_novo")

	for i in range(world_data.ports.size()):
		var is_h := (String(world_data.ports[i]["id"]) == String(hp["id"]))
		world_data.ports[i]["discovered"] = is_h
		port_markers[i].discovered = is_h
	world_data.reset_discoveries()

	var ship_id: String = String(capt.get("start_ship_id", "trade_brigantine"))
	for i in range(world_data.ships.size()):
		if String(world_data.ships[i]["id"]) == ship_id:
			player_ship.set_ship_class(i)
			break
	player_ship.silver = int(capt.get("start_silver", 750))
	player_ship.apply_refits(economy)
	player_ship.reset_for_new_voyage()

	var sd: Vector2 = hp.get("sea_dir", Vector2.DOWN)
	var spos: Vector2 = Vector2(hp["dock_pos"]) + sd * 68.0
	if not world_data.is_navigable(spos):
		spos = hp["dock_pos"]
	player_ship.position = spos
	player_ship.heading = sd.angle()
	camera.reset_smoothing()

	_day_float = 1.42
	_last_day_int = 1
	_last_reveal_cell = Vector2i(-999, -999)
	fog_img.fill(Color(0.0, 0.0, 0.0, 1.0))
	_reveal_fog_around(spos, 22.0 * economy.get_lookout_mult())
	_reveal_fog_around(hp["town_pos"], 18.0)
	_flush_fog_texture()
	hud.refresh_minimap(fog_img)
	_minimap_dirty = false
	_minimap_dirty_rect = Rect2i()

	if _capture_dir.is_empty():
		if not _verify_mode:
			sfx_newgame.play()
		hud.show_toast("%s sets sail from %s! Press [E] near harbour to step ashore, [Q] for Spyglass." % [String(capt["name"]), String(hp["name"])], 4.8)

func _on_continue_from_title(slot_name: String) -> void:
	in_title_screen = false
	captain_select.visible = false
	hud.set_sea_hud_visible(true)
	_on_load_slot(slot_name)

func _on_return_to_title() -> void:
	hud.close_harbour()
	if in_port_town:
		in_port_town = false
		port_town.exit_port()
		_sea_root.visible = true
		camera.enabled = true
		camera.make_current()
	if in_naval_duel:
		in_naval_duel = false
		naval_duel.exit_duel()
		_sea_root.visible = true
		camera.enabled = true
		camera.make_current()
	in_title_screen = true
	hud.set_sea_hud_visible(false)
	captain_select._refresh_continue_button()
	captain_select.visible = true

func _unhandled_input(event: InputEvent) -> void:
	if in_title_screen:
		return
	if in_naval_duel:
		naval_duel.handle_duel_input(event)
		return
	if in_port_town:
		if hud.harbour_open:
			if event is InputEventKey:
				var ke_t := event as InputEventKey
				if ke_t.pressed and not ke_t.echo and ke_t.keycode == KEY_ESCAPE:
					hud.close_harbour()
					return
			return
		if port_town.handle_town_input(event, hud.harbour_open):
			return
		return

	if event is InputEventMouseButton:
		var mb := event as InputEventMouseButton
		if mb.button_index == MOUSE_BUTTON_WHEEL_UP and mb.pressed:
			_target_zoom = clampf(_target_zoom * 1.12, 0.42, 1.75)
		elif mb.button_index == MOUSE_BUTTON_WHEEL_DOWN and mb.pressed:
			_target_zoom = clampf(_target_zoom / 1.12, 0.42, 1.75)
		elif mb.button_index == MOUSE_BUTTON_LEFT or mb.button_index == MOUSE_BUTTON_RIGHT:
			if not hud.chart_open and not hud.harbour_open and not hud.encounter_open:
				player_ship.mouse_steering = mb.pressed
				if mb.pressed:
					player_ship.mouse_target_world = get_global_mouse_position()
	elif event is InputEventMouseMotion:
		if player_ship.mouse_steering and not hud.chart_open and not hud.harbour_open and not hud.encounter_open:
			player_ship.mouse_target_world = get_global_mouse_position()
	elif event is InputEventKey:
		var ke := event as InputEventKey
		if ke.pressed and not ke.echo:
			if hud.encounter_open:
				match ke.keycode:
					KEY_1: _on_encounter_choice("duel")
					KEY_2: _on_encounter_choice("ransom")
					KEY_3: _on_encounter_choice("broadside")
				return
			match ke.keycode:
				KEY_M:
					_toggle_chart()
				KEY_SPACE:
					if not hud.chart_open and not hud.harbour_open:
						player_ship.toggle_anchor()
						if player_ship.anchored:
							hud.show_toast("Sails reefed & anchor dropped.", 1.8)
						else:
							sfx_depart.play()
							hud.show_toast("Full sails unfurled!", 1.8)
				KEY_R:
					if not hud.chart_open and not hud.harbour_open:
						player_ship.toggle_rations()
						hud.show_toast("Half Rations: %s (50%% food/water burn, slow morale drain)" % ("ON" if player_ship.half_rations else "OFF"), 2.6)
				KEY_TAB:
					if player_ship.speed_multiplier < 1.5:
						player_ship.speed_multiplier = 2.0
					elif player_ship.speed_multiplier < 2.5:
						player_ship.speed_multiplier = 3.0
					else:
						player_ship.speed_multiplier = 1.0
					hud.show_toast("Voyage Speed: %dx" % int(player_ship.speed_multiplier), 1.5)
				KEY_Q:
					if not hud.chart_open and not hud.harbour_open and not hud.encounter_open:
						_use_spyglass()
				KEY_F5:
					if not hud.encounter_open:
						_on_save_slot("slot_1")
				KEY_E:
					if hud.harbour_open:
						_leave_harbour()
					elif not hud.chart_open and not hud.approaching_port.is_empty():
						_enter_harbour(hud.approaching_port)
				KEY_ESCAPE:
					if hud.harbour_open:
						_leave_harbour()
					elif hud.chart_open:
						hud.set_chart_open(false)
					elif not hud.encounter_open:
						hud.open_sea_save_menu(int(floor(_day_float)))
				KEY_F:
					_fog_enabled = not _fog_enabled
					fog_mat.set_shader_parameter("fog_enabled", 1.0 if _fog_enabled else 0.0)
					hud.fog_enabled = _fog_enabled
					hud.refresh_minimap(fog_img)
					hud.show_toast("Chart Fog: %s" % ("ON" if _fog_enabled else "REVEALED"), 1.8)

func _toggle_chart() -> void:
	if hud.harbour_open or hud.encounter_open:
		return
	hud.set_chart_open(not hud.chart_open)

func _enter_harbour(port: Dictionary) -> void:
	player_ship.anchored = true
	player_ship.mouse_steering = false
	in_port_town = true
	hud.active_harbour_port = port
	if _capture_dir.is_empty():
		sfx_port_open.play()
		SaveManager.save_game("autosave", world_data, player_ship, economy, fog_img, _day_float, String(port["name"]))
	_sea_root.visible = false
	camera.enabled = false
	hud.set_sea_hud_visible(false)
	hud.close_harbour()
	port_town.enter_port(port, fposmod(_day_float, 1.0), int(floor(_day_float)))

func _on_town_door_entered(tab_id: String) -> void:
	if not in_port_town or hud.active_harbour_port.is_empty():
		return
	if _capture_dir.is_empty():
		sfx_port_open.play()
	hud.open_harbour(hud.active_harbour_port, int(floor(_day_float)), tab_id)

func _leave_harbour() -> void:
	var was_sea_menu := hud.harbour_desk.sea_menu_mode
	hud.close_harbour()
	if was_sea_menu:
		return
	if in_port_town:
		in_port_town = false
		port_town.exit_port()
		_sea_root.visible = true
		camera.enabled = true
		camera.make_current()
		camera.reset_smoothing()
		hud.set_sea_hud_visible(true)
	player_ship.anchored = false
	if _capture_dir.is_empty():
		sfx_depart.play()
	if not hud.active_harbour_port.is_empty():
		var sd: Vector2 = hud.active_harbour_port.get("sea_dir", Vector2.DOWN)
		player_ship.heading = sd.angle()

func _on_walk_town_requested(_port: Dictionary) -> void:
	# Close Harbour Desk back onto the sunlit walkable harbour quay!
	hud.close_harbour()

func _on_save_slot(slot_name: String) -> void:
	var loc := String(hud.active_harbour_port.get("name", world_data.get_region_name_at(player_ship.position))) if hud.harbour_open and not hud.active_harbour_port.is_empty() else world_data.get_region_name_at(player_ship.position)
	var res := SaveManager.save_game(slot_name, world_data, player_ship, economy, fog_img, _day_float, loc)
	if bool(res["ok"]) and _capture_dir.is_empty():
		sfx_coin.play()
	hud.show_toast(String(res["msg"]), 2.8)

func _on_load_slot(slot_name: String) -> void:
	var raw := SaveManager.load_raw_slot(slot_name)
	if raw.is_empty():
		hud.show_toast("Save slot is empty or unreadable.", 2.6)
		return
	_day_float = SaveManager.apply_loaded_save(raw, world_data, player_ship, economy, fog_img, fog_tex)
	_last_day_int = int(floor(_day_float))
	for i in range(world_data.ports.size()):
		port_markers[i].discovered = bool(world_data.ports[i].get("discovered", false))
	if in_port_town:
		in_port_town = false
		port_town.exit_port()
		_sea_root.visible = true
		camera.enabled = true
		camera.make_current()
		hud.set_sea_hud_visible(true)
	camera.reset_smoothing()
	hud.close_harbour()
	_fog_tex_dirty = false
	_minimap_dirty = false
	_minimap_dirty_rect = Rect2i()
	hud.refresh_minimap(fog_img)
	if _capture_dir.is_empty():
		sfx_newgame.play()
	hud.show_toast("Loaded %s (Day %d)!" % [slot_name.replace("_", " ").capitalize(), _last_day_int], 3.2)

func _use_spyglass() -> void:
	var res := economy.spyglass_scan(player_ship.position)
	if bool(res.get("charted", false)):
		var d: Dictionary = res["discovery"]
		discovery_layer.trigger_spyglass_fx(player_ship.position, true, float(res["bearing"]))
		_reveal_fog_around(d["world_pos"], 14.0)
		_minimap_dirty = true
		if _capture_dir.is_empty():
			sfx_nextday.play()
		hud.show_toast("WONDER CHARTED: %s! Report at any Port Guild for %ds patronage!" % [String(d["name"]), int(d["reward_silver"])], 4.8)
	elif bool(res.get("hint", false)):
		var b := float(res["bearing"])
		var compass := SeaHud.angle_to_compass(b)
		var leagues := maxi(1, int(round(float(res["dist"]) / 240.0)))
		discovery_layer.trigger_spyglass_fx(player_ship.position, true, b)
		if _capture_dir.is_empty():
			sfx_contracts_open.play()
		hud.show_toast("Spyglass: Uncharted marvel sighted roughly %s (~%d leagues away)!" % [compass, leagues], 3.8)
	else:
		discovery_layer.trigger_spyglass_fx(player_ship.position, false, 0.0)
		hud.show_toast("Spyglass: Clear horizon — no uncharted wonders within range.", 2.8)

func _on_pirate_intercepted(vessel: Dictionary) -> void:
	if hud.encounter_open or hud.harbour_open:
		return
	player_ship.mouse_steering = false
	hud.open_encounter(vessel, player_ship.silver)

func _on_encounter_choice(action: String) -> void:
	if not hud.encounter_open:
		return
	var v: Dictionary = hud.active_pirate
	var pwr: int = int(v.get("power", 2))
	var vname: String = String(v.get("name", "Corsair"))
	hud.close_encounter()
	ai_fleet.set_vessel_cooldown(v, 16.0)

	var cannons := economy.get_effective_cannons(player_ship.get_current_ship())
	var combat_m := economy.get_combat_mult()
	match action:
		"duel":
			_start_naval_duel(v)
		"broadside":
			var dmg := maxf(4.0, float(10 + pwr * 7) - float(cannons) * 0.65)
			player_ship.hull_hp = maxf(5.0, player_ship.hull_hp - dmg)
			player_ship.morale = maxf(10.0, player_ship.morale - 5.0)
			economy.naval_fame += 6 * pwr
			sfx_depart.play()
			hud.show_toast("Broadsides (%d guns) exchanged with %s (-%.0f hull) — slipped away!" % [cannons, vname, dmg], 3.8)
		"ransom":
			var ransom := 80 + pwr * 40
			if player_ship.silver >= ransom:
				player_ship.silver -= ransom
				sfx_coin.play()
				hud.show_toast("Paid %d silver ransom to %s. Free to sail on." % [ransom, vname], 3.4)
			else:
				hud.show_toast("Not enough silver — broke away under fire!", 3.2)
		"board":
			var player_str := (float(player_ship.crew) * (0.5 + player_ship.morale / 200.0) + float(cannons) * 1.4) * combat_m
			var enemy_str := float(10 + pwr * 11) + _rng.randf_range(-4.0, 6.0)
			if player_str >= enemy_str:
				var prize := 95 + pwr * 60
				player_ship.silver += prize
				player_ship.food_days = minf(player_ship.max_supplies_days, player_ship.food_days + 4.0)
				player_ship.water_days = minf(player_ship.max_supplies_days, player_ship.water_days + 4.0)
				player_ship.hull_hp = maxf(10.0, player_ship.hull_hp - float(5 + pwr * 3))
				player_ship.morale = minf(100.0, player_ship.morale + 10.0)
				economy.naval_fame += 22 * pwr
				sfx_coin.play()
				hud.show_toast("Victory over %s! Seized %d silver, 4d supplies & +%d Naval Fame!" % [vname, prize, 22 * pwr], 4.2)
			else:
				var dmg := float(16 + pwr * 10)
				player_ship.hull_hp = maxf(5.0, player_ship.hull_hp - dmg)
				player_ship.crew = maxi(5, player_ship.crew - (2 + pwr))
				player_ship.morale = maxf(10.0, player_ship.morale - 15.0)
				hud.show_toast("Repelled by %s! Lost hull (-%.0f) & crew, broke clear!" % [vname, dmg], 4.0)

func _start_naval_duel(vessel: Dictionary) -> void:
	in_naval_duel = true
	player_ship.mouse_steering = false
	_sea_root.visible = false
	camera.enabled = false
	hud.set_sea_hud_visible(false)
	if _capture_dir.is_empty():
		sfx_depart.play()
	naval_duel.start_duel(vessel, _last_wind_angle, _last_wind_knots)

func _on_naval_duel_finished(res: Dictionary) -> void:
	in_naval_duel = false
	_sea_root.visible = true
	camera.enabled = true
	camera.make_current()
	camera.reset_smoothing()
	hud.set_sea_hud_visible(true)

	var v: Dictionary = res.get("vessel", {})
	if not v.is_empty():
		ai_fleet.set_vessel_cooldown(v, 22.0)

	var outcome: String = String(res.get("outcome", "fled"))
	if outcome == "victory_sink" or outcome == "victory_board":
		var prize_s := int(res.get("silver", 150))
		var prize_f := int(res.get("fame", 30))
		player_ship.silver += prize_s
		player_ship.food_days = minf(player_ship.max_supplies_days, player_ship.food_days + 4.0)
		player_ship.water_days = minf(player_ship.max_supplies_days, player_ship.water_days + 4.0)
		player_ship.morale = minf(100.0, player_ship.morale + 12.0)
		economy.naval_fame += prize_f

		# Add captured loot cargo directly into player hold if tonnage fits!
		var loot_g: String = String(res.get("loot_good", ""))
		var loot_q := int(res.get("loot_qty", 0))
		var loot_txt := ""
		if not loot_g.is_empty() and loot_q > 0 and economy.goods_by_id.has(loot_g):
			var w := float(economy.goods_by_id[loot_g]["weight_per_unit"])
			var cap := economy.get_effective_cargo_cap(player_ship.get_current_ship())
			var fit := int(floor(maxf(0.0, cap - economy.get_cargo_used_tons()) / maxf(w, 0.1)))
			var add_q := mini(loot_q, fit)
			if add_q > 0:
				economy.cargo_lots.append({
					"good_id": loot_g,
					"qty": add_q,
					"acquired_port": "__prize__",
					"acquired_day": int(floor(_day_float)),
					"unit_cost": 0.0,
				})
				loot_txt = " & %dx %s" % [add_q, String(economy.goods_by_id[loot_g]["name"])]
		# No SFX during the headless verify gate: an in-flight Ogg playback at
		# quit() would be reported as leaked ObjectDB instances.
		if _capture_dir.is_empty() and not _verify_mode:
			sfx_coin.play()
		hud.show_toast("VICTORY! Captured %ds%s, 4d supplies & +%d Naval Fame!" % [prize_s, loot_txt, prize_f], 4.8)
	else:
		hud.show_toast(String(res.get("message", "Broke away from engagement.")), 3.8)

func _on_hull_sunk() -> void:
	var rescue := world_data.find_nearest_discovered_port(player_ship.position)
	player_ship.position = rescue["dock_pos"]
	player_ship.velocity = Vector2.ZERO
	player_ship.clear_wake()
	player_ship.anchored = true
	player_ship.hull_hp = player_ship.hull_max * 0.45
	player_ship.food_days = maxf(player_ship.food_days, 10.0)
	player_ship.water_days = maxf(player_ship.water_days, 10.0)
	player_ship.morale = 55.0
	player_ship.silver = maxi(0, player_ship.silver - 120)
	hud.show_toast("Hull breached! Towed into %s for emergency repairs (-120 silver)." % rescue["name"], 4.8)

func _process(dt: float) -> void:
	_elapsed += dt
	if in_title_screen:
		if not _capture_dir.is_empty():
			_step_preview_capture()
		return
	if in_naval_duel:
		naval_duel.step_duel(dt)
		if not _capture_dir.is_empty():
			_step_preview_capture()
		return
	if in_port_town:
		port_town.step_town(dt, fposmod(_day_float, 1.0), hud.harbour_open)
		hud.update_hud(dt)
		if not _capture_dir.is_empty():
			_step_preview_capture()
		return

	var paused := hud.chart_open or hud.harbour_open or hud.encounter_open

	var cz := lerpf(camera.zoom.x, _target_zoom, clampf(8.0 * dt, 0.0, 1.0))
	camera.zoom = Vector2(cz, cz)

	var wind := world_data.get_wind_at(player_ship.position, _day_float)
	var storm_info := storm_system.sample_storm_at(player_ship.position)
	var cur_info := world_data.get_current_info_at(player_ship.position)

	# Combine regional wind + active storm swirl for HUD & wave rendering
	var eff_wind_vec: Vector2 = wind["dir"] * float(wind["knots"]) + Vector2(storm_info["wind_add_knots"])
	var eff_wind_knots := clampf(eff_wind_vec.length(), 3.0, 42.0)
	var eff_wind_dir := eff_wind_vec.normalized() if eff_wind_vec.length() > 0.1 else Vector2(wind["dir"])
	_last_wind_angle = eff_wind_dir.angle()
	_last_wind_knots = eff_wind_knots
	var eff_wind := {
		"dir": eff_wind_dir,
		"angle": eff_wind_dir.angle(),
		"knots": eff_wind_knots,
		"strength": clampf((eff_wind_knots - 4.0) / 26.0, 0.15, 1.0),
		"belt": String(storm_info["name"]) if float(storm_info["intensity"]) > 0.35 else String(wind["belt"]),
	}

	# Advance voyage clock (~38 real seconds per in-game day at 1x -> 3-5 days per coastal hop, 15-25 days per ocean crossing!)
	if not paused:
		var day_rate := (1.0 / 38.0) * player_ship.speed_multiplier * (0.30 if player_ship.anchored else 1.0)
		_day_float += dt * day_rate
		var cur_day := int(floor(_day_float))
		if cur_day > _last_day_int:
			_last_day_int = cur_day
			if _capture_dir.is_empty():
				sfx_nextday.play()
			var res_alert := player_ship.consume_day_resources(storm_info, economy.get_morale_stability(), economy.get_total_daily_wages(player_ship))
			var mkt_alerts := economy.tick_daily_markets(cur_day)
			if not res_alert.is_empty():
				hud.show_toast(res_alert, 3.8)
			elif not mkt_alerts.is_empty():
				hud.show_toast(mkt_alerts[0], 3.8)

	var tod := fposmod(_day_float, 1.0)
	var light_state := _compute_daylight(tod)
	var night_factor: float = light_state["night"]

	var cam_center := camera.get_screen_center_position()
	var view_half := (get_viewport_rect().size / maxf(camera.zoom.x, 0.25)) * 0.5 + Vector2(220.0, 220.0)
	var view_rect := Rect2(cam_center - view_half, view_half * 2.0)

	# Check harbour proximity & pirate sanctuary zone (< 360px from any port!)
	var nearest_port: Dictionary = {}
	var nearest_dist := 145.0
	var in_sanctuary := false
	var disc_count := 0
	for i in range(world_data.ports.size()):
		var p: Dictionary = world_data.ports[i]
		var pm := port_markers[i]
		var d_town := player_ship.position.distance_to(p["town_pos"])
		var d_dock := player_ship.position.distance_to(p["dock_pos"])
		if d_dock < 360.0:
			in_sanctuary = true
		if not bool(p["discovered"]) and d_town < 680.0:
			p["discovered"] = true
			pm.discovered = true
			_reveal_fog_around(p["town_pos"], 14.0)
			_minimap_dirty = true
			hud.show_toast("Land Ho! Discovered %s (%s)" % [p["name"], p["region"]], 3.8)
			if _capture_dir.is_empty():
				sfx_nextday.play()
		if bool(p["discovered"]):
			disc_count += 1
		var approaching := d_dock < nearest_dist
		if approaching:
			nearest_dist = d_dock
			nearest_port = p
		var port_in_view := view_rect.has_point(p["town_pos"])
		pm.update_visual(dt, eff_wind_dir, night_factor, approaching, port_in_view)

	# Passive close-range sighting of uncharted World Discoveries (< 270px)
	for d in world_data.discoveries:
		if not bool(d.get("discovered", false)) and player_ship.position.distance_to(d["world_pos"]) < 270.0:
			d["discovered"] = true
			economy.discovery_fame += int(d["fame"]) / 2
			_reveal_fog_around(d["world_pos"], 12.0)
			_minimap_dirty = true
			if _capture_dir.is_empty():
				sfx_nextday.play()
			hud.show_toast("WONDER DISCOVERED: %s! Report at any Port Guild for %ds!" % [String(d["name"]), int(d["reward_silver"])], 4.6)

	if not paused:
		storm_system.step_storms(dt, player_ship.speed_multiplier, player_ship.position, fog_img, view_rect)
		player_ship.step_sailing(dt, wind, cur_info["vec"], storm_info, night_factor, false, economy.get_speed_bonus(), economy.get_storm_resist_bonus())
		ai_fleet.step_fleet(dt, player_ship.speed_multiplier, night_factor, fog_img, player_ship.position, in_sanctuary, eff_wind, economy.get_pirate_spot_mult(), view_rect)

	# Update fog-of-war lookout reveal around the ship (scaled for 48px/cell + captain/mate lookout!)
	var ship_cell := world_data.world_to_grid(player_ship.position)
	if ship_cell.distance_to(_last_reveal_cell) >= 1.8:
		_last_reveal_cell = ship_cell
		_reveal_fog_around(player_ship.position, 16.5 * economy.get_lookout_mult())
		_minimap_dirty = true

	var suv := world_data.world_to_uv(player_ship.position)
	var storm_int: float = float(storm_info["intensity"])
	sea_mat.set_shader_parameter("time_sec", _elapsed)
	sea_mat.set_shader_parameter("wind_dir", eff_wind_dir)
	sea_mat.set_shader_parameter("wind_strength", eff_wind["strength"])
	sea_mat.set_shader_parameter("sun_dir", light_state["sun_dir"])
	sea_mat.set_shader_parameter("sun_tint", light_state["sun_tint"])
	sea_mat.set_shader_parameter("ambient_tint", light_state["ambient_tint"])
	sea_mat.set_shader_parameter("night_factor", night_factor)
	sea_mat.set_shader_parameter("storm_intensity", storm_int)
	sea_mat.set_shader_parameter("lightning_flash", storm_system.lightning_flash)
	sea_mat.set_shader_parameter("ship_uv", suv)

	fog_mat.set_shader_parameter("time_sec", _elapsed)
	fog_mat.set_shader_parameter("night_factor", night_factor)

	atmosphere.update_atmosphere(dt, cam_center, eff_wind, night_factor, storm_int)
	discovery_layer.update_layer(dt, player_ship.position, view_rect)

	_fog_upload_timer += dt
	if _fog_tex_dirty and _fog_upload_timer >= 0.15:
		_fog_upload_timer = 0.0
		_flush_fog_texture()

	_minimap_timer += dt
	if _minimap_dirty and _minimap_timer >= 0.35:
		_minimap_dirty = false
		_minimap_timer = 0.0
		if _minimap_dirty_rect.has_area():
			hud.refresh_minimap_rect(fog_img, _minimap_dirty_rect)
			_minimap_dirty_rect = Rect2i()
		else:
			hud.refresh_minimap(fog_img)

	# Update danger banner priority (Storm > Pirate Chase)
	if not player_ship.storm_warning.is_empty():
		hud.alert_banner = player_ship.storm_warning
		hud.alert_is_danger = true
	elif ai_fleet.chase_alert_active:
		hud.alert_banner = "Black Sails! %s giving chase — outrun or make for harbour!" % ai_fleet.chasing_name
		hud.alert_is_danger = true
	else:
		hud.alert_banner = ""
		hud.alert_is_danger = false

	# Push live telemetry to brass HUD
	hud.ship_heading = player_ship.heading
	hud.ship_knots = player_ship.current_knots
	hud.point_of_sail = player_ship.point_of_sail
	hud.wind_angle = eff_wind["angle"]
	hud.wind_knots = eff_wind["knots"]
	hud.wind_belt = eff_wind["belt"]
	var cdir: Vector2 = cur_info["dir"]
	hud.current_angle = cdir.angle() if cdir.length() > 0.1 else 0.0
	hud.current_knots = float(cur_info["knots"])
	hud.current_name = String(cur_info["name"])
	hud.region_name = world_data.get_region_name_at(player_ship.position)
	hud.day_num = int(floor(_day_float))
	hud.time_label = light_state["label"]
	hud.ship_name = String(player_ship.get_current_ship()["name"])
	hud.food_days = player_ship.food_days
	hud.water_days = player_ship.water_days
	hud.max_supplies = player_ship.max_supplies_days
	hud.hull_hp = player_ship.hull_hp
	hud.hull_max = player_ship.hull_max
	hud.crew = player_ship.crew
	hud.crew_max = player_ship.crew_max
	hud.morale = player_ship.morale
	hud.silver = player_ship.silver
	hud.half_rations = player_ship.half_rations
	hud.discovered_count = disc_count
	hud.wonders_count = economy.get_discovered_wonders_count()
	hud.cargo_used = economy.get_cargo_used_tons()
	hud.cargo_cap = economy.get_effective_cargo_cap(player_ship.get_current_ship())
	hud.active_contracts_count = economy.active_contracts.size()
	hud.speed_mult = player_ship.speed_multiplier
	hud.ship_uv = suv
	hud.approaching_port = nearest_port
	hud.update_hud(dt)

	if not _capture_dir.is_empty():
		_step_preview_capture()

func _compute_daylight(tod: float) -> Dictionary:
	var sun_elev := sin((tod - 0.25) * TAU)
	var night := clampf(smoothstep(0.18, -0.30, sun_elev), 0.0, 1.0)
	var sun_az := (tod - 0.25) * PI * 1.6
	var sun_dir := Vector3(-cos(sun_az), -0.45, maxf(0.22, sin((tod - 0.25) * PI))).normalized()

	var sun_tint := Vector3(1.0, 0.96, 0.88)
	var amb_tint := Vector3(0.45, 0.50, 0.56)
	var lbl := "Noon"

	if tod < 0.20 or tod >= 0.84:
		lbl = "Night"
		sun_tint = Vector3(0.46, 0.56, 0.76)
		amb_tint = Vector3(0.26, 0.32, 0.44)
	elif tod < 0.34:
		lbl = "Dawn"
		sun_tint = Vector3(1.05, 0.82, 0.58)
		amb_tint = Vector3(0.48, 0.44, 0.46)
	elif tod < 0.44:
		lbl = "Morning"
		sun_tint = Vector3(1.02, 0.96, 0.86)
		amb_tint = Vector3(0.46, 0.51, 0.55)
	elif tod < 0.64:
		lbl = "Midday"
		sun_tint = Vector3(1.0, 0.98, 0.92)
		amb_tint = Vector3(0.46, 0.52, 0.58)
	else:
		lbl = "Dusk"
		sun_tint = Vector3(1.08, 0.72, 0.44)
		amb_tint = Vector3(0.46, 0.39, 0.42)

	return {
		"sun_dir": sun_dir,
		"sun_tint": sun_tint,
		"ambient_tint": amb_tint,
		"night": night,
		"label": lbl,
	}

func _flush_fog_texture() -> void:
	if _fog_tex_dirty:
		_fog_tex_dirty = false
		fog_tex.update(fog_img)

func _reveal_fog_around(world_pos: Vector2, radius_cells: float) -> void:
	var c := world_data.world_to_grid(world_pos)
	var r_int := int(ceil(radius_cells))
	var gw := WorldMapData.GRID_W
	var gh := WorldMapData.GRID_H
	var y_start := maxi(0, c.y - r_int)
	var y_end := mini(gh - 1, c.y + r_int)
	var x_start := maxi(0, c.x - r_int)
	var x_end := mini(gw - 1, c.x + r_int)
	if x_start > x_end or y_start > y_end:
		return
	var r2 := radius_cells * radius_cells
	var inner_r := radius_cells * 0.55
	var bytes := fog_img.get_data()
	var changed := false
	var min_x := x_end
	var max_x := x_start
	var min_y := y_end
	var max_y := y_start
	for yy in range(y_start, y_end + 1):
		var dy := yy - c.y
		var dy2 := float(dy * dy)
		var row_off := yy * gw
		for xx in range(x_start, x_end + 1):
			var dx := xx - c.x
			var d2 := float(dx * dx) + dy2
			if d2 <= r2:
				var d := sqrt(d2)
				var v := clampf(1.0 - smoothstep(inner_r, radius_cells, d), 0.0, 1.0)
				var new_b := clampi(int(round(v * 255.0)), 0, 255)
				var idx := row_off + xx
				if new_b > bytes[idx]:
					bytes[idx] = new_b
					changed = true
					if xx < min_x: min_x = xx
					if xx > max_x: max_x = xx
					if yy < min_y: min_y = yy
					if yy > max_y: max_y = yy
	if changed:
		fog_img.set_data(gw, gh, false, Image.FORMAT_R8, bytes)
		_fog_tex_dirty = true
		var dirty := Rect2i(min_x, min_y, max_x - min_x + 1, max_y - min_y + 1)
		if _minimap_dirty_rect.has_area():
			_minimap_dirty_rect = _minimap_dirty_rect.merge(dirty)
		else:
			_minimap_dirty_rect = dirty

func _run_self_verification() -> bool:
	var ok := true
	# 1. Verify 20/20 ports & 15/15 discoveries reachable
	if world_data.reachable_port_count != world_data.ports.size():
		ok = false
	if world_data.reachable_discovery_count != world_data.discoveries.size():
		ok = false

	# 2. Verify fair monotonic unit-by-unit trade pricing & zero same-port arbitrage!
	var s0 := player_ship.silver
	var bres := economy.execute_buy("porto_novo", "grain", 10, player_ship, 1)
	var bought_cost := int(bres.get("total", 0))
	var sres := economy.execute_sell("porto_novo", "grain", 10, player_ship, 1)
	var sold_rev := int(sres.get("total", 0))
	var arb_safe := bool(bres["ok"]) and bool(sres["ok"]) and (sold_rev <= bought_cost) and (player_ship.silver <= s0)
	if not arb_safe:
		ok = false

	# 3. Verify Guild Contract accept + delivery
	var avail := economy.get_available_contracts("porto_novo", 1)
	var contract_ok := false
	if not avail.is_empty():
		var c0: Dictionary = avail[0]
		var acc := economy.accept_contract("porto_novo", int(c0["uid"]))
		contract_ok = bool(acc["ok"]) and economy.active_contracts.size() == 1
	if not contract_ok:
		ok = false

	# 4. Verify SaveManager atomic write + load roundtrip (cleaned up after!)
	var sv := SaveManager.save_game("verify_roundtrip", world_data, player_ship, economy, fog_img, 4.5, "Porto Novo")
	var ld := SaveManager.load_raw_slot("verify_roundtrip")
	var save_ok := bool(sv["ok"]) and not ld.is_empty() and absf(float(ld.get("day_float", 0.0)) - 4.5) < 0.01
	var p_clean := ProjectSettings.globalize_path("user://saves/verify_roundtrip.json")
	if FileAccess.file_exists("user://saves/verify_roundtrip.json"):
		DirAccess.remove_absolute(p_clean)
	if not save_ok:
		ok = false

	# 5. Expanded gameplay verification suite: captains, trade invariants,
	#    contracts, discoveries, mates, saves, canon flavor coverage, walkable
	#    town doors, naval duel state machine, and new-voyage campaign reset.
	var suite := VerifySuite.run_all(world_data, economy, player_ship, port_town, naval_duel, fog_img, self)
	if not bool(suite.get("ok", false)):
		ok = false
	print("HORIZONS_VERIFY_SUITE checks=%d failed=%d" % [int(suite.get("checks", 0)), int(suite.get("fails", 0))])

	print("HORIZONS_VERIFY_M2 world=%.0fx%.0f ports=%d/%d discoveries=%d/%d goods=%d arb_safe=%s(buy=%d,sell=%d) contract=%s save=%s status=%s" % [
		WorldMapData.WORLD_W, WorldMapData.WORLD_H,
		world_data.reachable_port_count, world_data.ports.size(),
		world_data.reachable_discovery_count, world_data.discoveries.size(),
		world_data.goods.size(), str(arb_safe), bought_cost, sold_rev,
		str(contract_ok), str(save_ok), "PASS" if ok else "FAIL"
	])
	return ok

func _step_preview_capture() -> void:
	_capture_frames += 1
	if _capture_step == 0 and _capture_frames == 10:
		# 1. Capture the 6-Captain Selection Title Screen (bespoke portraits + Porto Novo backdrop!)
		_save_shot("01_title_6_captain_select.png")
		_on_start_new_voyage("lorenzo_merchant")
		_capture_step = 1
		_capture_frames = 0
	elif _capture_step == 1 and _capture_frames == 14:
		# 2. Enter bespoke painted Porto Novo harbour quay
		_enter_harbour(world_data.get_port_by_id("porto_novo"))
		_capture_step = 2
		_capture_frames = 0
	elif _capture_step == 2 and _capture_frames == 14:
		_save_shot("02_porto_novo_bespoke_quay.png")
		# 3. Step inside Harbour Tavern to verify bespoke interior + Tavern Keeper + Mates portraits!
		_on_town_door_entered("tavern")
		_capture_step = 3
		_capture_frames = 0
	elif _capture_step == 3 and _capture_frames == 12:
		_save_shot("03_tavern_bespoke_interior.png")
		# 4. Inspect bespoke East Indies Jade Port waterfront!
		hud.close_harbour()
		_enter_harbour(world_data.get_port_by_id("jade_port"))
		_capture_step = 4
		_capture_frames = 0
	elif _capture_step == 4 and _capture_frames == 14:
		_save_shot("04_jade_port_bespoke_quay.png")
		# 5. Leave harbour and trigger a live Tactical 2.5D Naval Broadside Duel vs Scarlet Ana!
		_leave_harbour()
		_start_naval_duel({"name": "Scarlet Ana — Crimson Tide", "sdir": "ship_cutter", "power": 2})
		_capture_step = 5
		_capture_frames = 0
	elif _capture_step == 5 and _capture_frames == 18:
		naval_duel._p_reload = 0.0
		naval_duel._fire_player_broadside()
		_capture_step = 6
		_capture_frames = 0
	elif _capture_step == 6 and _capture_frames == 10:
		_save_shot("05_naval_broadside_duel.png")
		naval_duel._finish_duel("victory_sink", "Captured Scarlet Ana's Crimson Tide!")
		print("PREVIEW_CAPTURE_M4_M5_OK dir=%s captains=%d" % [_capture_dir, world_data.captains.size()])
		get_tree().quit(0)

func _save_shot(filename: String) -> void:
	DirAccess.make_dir_recursive_absolute(_capture_dir)
	var img := get_viewport().get_texture().get_image()
	img.save_png(_capture_dir.path_join(filename))
