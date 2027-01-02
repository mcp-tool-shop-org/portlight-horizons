class_name SeaHud
extends CanvasLayer

signal set_sail_requested()
signal toggle_map_requested()
signal encounter_choice(action: String)
signal walk_town_requested(port: Dictionary)
signal save_slot_requested(slot_name: String)
signal load_slot_requested(slot_name: String)
signal return_to_title_requested()
signal sfx_coin_requested()
signal sfx_contract_requested()
signal ship_upgraded()

var world_data: WorldMapData
var storm_system: StormSystem
var economy: EconomyManager
var chart_open: bool = false
var harbour_open: bool = false
var encounter_open: bool = false
var active_harbour_port: Dictionary = {}
var active_pirate: Dictionary = {}

var harbour_desk: HarbourDesk
var _hud_draw: Control
var _mini_btn: Button
var _minimap_tex: ImageTexture
var _minimap_img: Image
var _minimap_bytes: PackedByteArray
var _minimap_terrain_bytes: PackedByteArray
var _minimap_showing_full_terrain: bool = false
var _hud_telemetry_sig: String = ""
var _chart_dirty: bool = false
var _full_chart_panel: Control
var _sea_hud_visible: bool = true

var _encounter_panel: PanelContainer
var _enc_portrait: TextureRect
var _enc_title: Label
var _enc_desc: Label
var _enc_ransom_btn: Button

# Live telemetry read by _hud_draw
var ship_heading: float = 0.0
var ship_knots: float = 0.0
var point_of_sail: String = "BROAD REACH"
var wind_angle: float = 0.0
var wind_knots: float = 12.0
var wind_belt: String = "Mediterranean Breezes"
var current_angle: float = 0.0
var current_knots: float = 0.0
var current_name: String = ""
var region_name: String = "Mediterranean Sea"
var day_num: int = 1
var time_label: String = "Morning"
var ship_name: String = "Trade Brigantine"
var food_days: float = 20.0
var water_days: float = 20.0
var max_supplies: float = 26.0
var hull_hp: float = 100.0
var hull_max: float = 100.0
var crew: int = 24
var crew_max: int = 24
var morale: float = 100.0
var silver: int = 650
var half_rations: bool = false
var discovered_count: int = 1
var total_ports: int = 20
var wonders_count: int = 0
var total_wonders: int = 15
var cargo_used: float = 0.0
var cargo_cap: float = 80.0
var active_contracts_count: int = 0
var speed_mult: float = 1.0
var ship_uv: Vector2 = Vector2(0.40, 0.22)
var approaching_port: Dictionary = {}
var toast_text: String = ""
var toast_timer: float = 0.0
var alert_banner: String = ""
var alert_is_danger: bool = false
var fog_enabled: bool = true

func setup(p_world: WorldMapData, p_storms: StormSystem, p_economy: EconomyManager, p_ship: ShipController) -> void:
	layer = 20
	world_data = p_world
	storm_system = p_storms
	economy = p_economy
	total_ports = p_world.ports.size()
	total_wonders = p_world.discoveries.size()
	var mw := WorldMapData.GRID_W / 2
	var mh := WorldMapData.GRID_H / 2
	_precompute_minimap_terrain(mw, mh)
	_minimap_bytes = PackedByteArray()
	_minimap_bytes.resize(mw * mh * 4)
	_fill_minimap_parchment(_minimap_bytes)
	_minimap_img = Image.create_from_data(mw, mh, false, Image.FORMAT_RGBA8, _minimap_bytes)
	_minimap_tex = ImageTexture.create_from_image(_minimap_img)

	_hud_draw = _HudCanvas.new(self)
	_hud_draw.set_anchors_preset(Control.PRESET_FULL_RECT)
	_hud_draw.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_hud_draw)

	_mini_btn = Button.new()
	_mini_btn.flat = true
	_mini_btn.tooltip_text = "Click or press [M] to open World Chart"
	_mini_btn.anchor_left = 1.0
	_mini_btn.anchor_top = 1.0
	_mini_btn.anchor_right = 1.0
	_mini_btn.anchor_bottom = 1.0
	_mini_btn.offset_left = -242.0
	_mini_btn.offset_top = -194.0
	_mini_btn.offset_right = -18.0
	_mini_btn.offset_bottom = -18.0
	_mini_btn.pressed.connect(func(): toggle_map_requested.emit())
	add_child(_mini_btn)

	_full_chart_panel = _FullChartCanvas.new(self)
	_full_chart_panel.set_anchors_preset(Control.PRESET_FULL_RECT)
	_full_chart_panel.visible = false
	_full_chart_panel.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(_full_chart_panel)

	var close_chart_btn := Button.new()
	close_chart_btn.text = "Close Chart [M]"
	close_chart_btn.anchor_left = 0.5
	close_chart_btn.anchor_top = 1.0
	close_chart_btn.anchor_right = 0.5
	close_chart_btn.anchor_bottom = 1.0
	close_chart_btn.offset_left = -84.0
	close_chart_btn.offset_top = -62.0
	close_chart_btn.offset_right = 84.0
	close_chart_btn.offset_bottom = -26.0
	_style_brass_button(close_chart_btn)
	close_chart_btn.pressed.connect(func(): set_chart_open(false))
	_full_chart_panel.add_child(close_chart_btn)

	harbour_desk = HarbourDesk.new()
	harbour_desk.setup(world_data, economy, p_ship)
	harbour_desk.close_requested.connect(func(): set_sail_requested.emit())
	harbour_desk.walk_town_requested.connect(func(p: Dictionary): walk_town_requested.emit(p))
	harbour_desk.save_slot_requested.connect(func(s: String): save_slot_requested.emit(s))
	harbour_desk.load_slot_requested.connect(func(s: String): load_slot_requested.emit(s))
	harbour_desk.return_to_title_requested.connect(func(): return_to_title_requested.emit())
	harbour_desk.sfx_coin_requested.connect(func(): sfx_coin_requested.emit())
	harbour_desk.sfx_contract_requested.connect(func(): sfx_contract_requested.emit())
	harbour_desk.toast_requested.connect(func(m: String): show_toast(m, 3.0))
	harbour_desk.ship_upgraded.connect(func(): ship_upgraded.emit())
	add_child(harbour_desk)
	_build_encounter_modal()

func _build_encounter_modal() -> void:
	_encounter_panel = PanelContainer.new()
	_encounter_panel.visible = false
	_encounter_panel.anchor_left = 0.5
	_encounter_panel.anchor_top = 0.5
	_encounter_panel.anchor_right = 0.5
	_encounter_panel.anchor_bottom = 0.5
	_encounter_panel.offset_left = -250.0
	_encounter_panel.offset_top = -155.0
	_encounter_panel.offset_right = 250.0
	_encounter_panel.offset_bottom = 155.0
	_apply_panel_style(_encounter_panel, Color(0.86, 0.26, 0.22, 0.95))
	add_child(_encounter_panel)

	var vbox := VBoxContainer.new()
	vbox.add_theme_constant_override("separation", 10)
	_encounter_panel.add_child(vbox)

	var head := HBoxContainer.new()
	head.add_theme_constant_override("separation", 12)
	vbox.add_child(head)

	var pf := PanelContainer.new()
	pf.custom_minimum_size = Vector2(78, 78)
	var pst := StyleBoxFlat.new()
	pst.border_color = Color(0.92, 0.34, 0.28, 0.95)
	pst.set_border_width_all(2)
	pst.set_content_margin_all(2)
	pf.add_theme_stylebox_override("panel", pst)
	head.add_child(pf)

	_enc_portrait = TextureRect.new()
	_enc_portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_enc_portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	_enc_portrait.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_enc_portrait.size_flags_vertical = Control.SIZE_EXPAND_FILL
	pf.add_child(_enc_portrait)

	var hv := VBoxContainer.new()
	hv.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	head.add_child(hv)

	var tag := Label.new()
	tag.text = "BLACK SAILS ALONGSIDE  ·  CORSAIR INTERCEPT"
	tag.add_theme_font_size_override("font_size", 12)
	tag.add_theme_color_override("font_color", Color(0.96, 0.42, 0.36))
	hv.add_child(tag)

	_enc_title = Label.new()
	_enc_title.add_theme_font_size_override("font_size", 22)
	_enc_title.add_theme_color_override("font_color", Color(0.98, 0.93, 0.84))
	hv.add_child(_enc_title)

	vbox.add_child(HSeparator.new())

	_enc_desc = Label.new()
	_enc_desc.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_enc_desc.add_theme_font_size_override("font_size", 14)
	_enc_desc.add_theme_color_override("font_color", Color(0.88, 0.84, 0.76))
	vbox.add_child(_enc_desc)

	var b1 := Button.new()
	b1.text = "[1] Fight Tactical 2.5D Naval Battle! (Sail, Broadside & Board)"
	_style_brass_button(b1, true)
	b1.pressed.connect(func(): encounter_choice.emit("duel"))
	vbox.add_child(b1)

	_enc_ransom_btn = Button.new()
	_enc_ransom_btn.text = "[2] Pay Ransom (120 silver — guaranteed safe passage)"
	_style_brass_button(_enc_ransom_btn)
	_enc_ransom_btn.pressed.connect(func(): encounter_choice.emit("ransom"))
	vbox.add_child(_enc_ransom_btn)

	var b3 := Button.new()
	b3.text = "[3] Quick Break-Away Under Fire (Trade hull damage, flee)"
	_style_brass_button(b3)
	b3.pressed.connect(func(): encounter_choice.emit("broadside"))
	vbox.add_child(b3)

func _apply_panel_style(panel: PanelContainer, border_col: Color) -> void:
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.10, 0.088, 0.075, 0.96)
	style.border_color = border_col
	style.set_border_width_all(2)
	style.set_corner_radius_all(6)
	style.content_margin_left = 22
	style.content_margin_right = 22
	style.content_margin_top = 18
	style.content_margin_bottom = 18
	panel.add_theme_stylebox_override("panel", style)

func _style_brass_button(btn: Button, primary: bool = false) -> void:
	var n := StyleBoxFlat.new()
	n.bg_color = Color(0.26, 0.20, 0.12, 0.95) if primary else Color(0.18, 0.15, 0.11, 0.92)
	n.border_color = Color(0.86, 0.70, 0.38, 0.95) if primary else Color(0.62, 0.50, 0.30, 0.85)
	n.set_border_width_all(1)
	n.set_corner_radius_all(4)
	n.content_margin_left = 10
	n.content_margin_right = 10
	n.content_margin_top = 6
	n.content_margin_bottom = 6
	var h := n.duplicate()
	h.bg_color = n.bg_color.lightened(0.14)
	btn.add_theme_stylebox_override("normal", n)
	btn.add_theme_stylebox_override("hover", h)
	btn.add_theme_stylebox_override("pressed", n)
	btn.add_theme_color_override("font_color", Color(0.97, 0.92, 0.80))

func show_toast(msg: String, duration: float = 3.2) -> void:
	toast_text = msg
	toast_timer = duration

func set_chart_open(open: bool) -> void:
	chart_open = open
	_full_chart_panel.visible = open
	if open:
		_chart_dirty = false
		_full_chart_panel.queue_redraw()

func set_sea_hud_visible(vis: bool) -> void:
	_sea_hud_visible = vis
	_hud_draw.visible = vis
	_mini_btn.visible = vis

func open_harbour(port_data: Dictionary, cur_day: int, initial_tab: String = "market") -> void:
	active_harbour_port = port_data
	harbour_open = true
	chart_open = false
	_full_chart_panel.visible = false
	harbour_desk.open_port(port_data, cur_day, initial_tab)

func open_sea_save_menu(cur_day: int) -> void:
	harbour_open = true
	chart_open = false
	_full_chart_panel.visible = false
	harbour_desk.open_sea_save_menu(cur_day)

func close_harbour() -> void:
	harbour_open = false
	harbour_desk.close_desk()

func open_encounter(vessel: Dictionary, player_silver: int) -> void:
	active_pirate = vessel
	encounter_open = true
	chart_open = false
	_full_chart_panel.visible = false
	_enc_title.text = String(vessel.get("name", "Corsair Vessel"))
	var pid_p := "res://assets/art/portraits/%s.png" % String(vessel.get("portrait_id", "npc_harbour_master"))
	if ResourceLoader.exists(pid_p):
		_enc_portrait.texture = load(pid_p) as Texture2D
	elif ResourceLoader.exists("res://assets/art/portraits/npc_harbour_master.png"):
		_enc_portrait.texture = load("res://assets/art/portraits/npc_harbour_master.png") as Texture2D
	var pwr: int = int(vessel.get("power", 2))
	var threat: String = ["Light Raider", "Veteran Corsair", "Heavy Pirate Brig"][clampi(pwr - 1, 0, 2)]
	var threat_desc := "%s has closed within grappling distance! Choose how to respond before they sweep your decks." % threat
	var parley := CanonFlavor.corsair_line(CanonFlavor.corsair_id_for_vessel(vessel), "parley", pwr)
	_enc_desc.text = threat_desc if parley.is_empty() else "\"%s\"\n\n%s" % [parley, threat_desc]
	var ransom := 80 + pwr * 40
	_enc_ransom_btn.text = "[2] Pay Ransom (%d silver — you have %d)" % [ransom, player_silver]
	_enc_ransom_btn.disabled = player_silver < ransom
	_encounter_panel.visible = true

func close_encounter() -> void:
	encounter_open = false
	_encounter_panel.visible = false

func _precompute_minimap_terrain(mw: int, mh: int) -> void:
	var gw := WorldMapData.GRID_W
	_minimap_terrain_bytes = PackedByteArray()
	_minimap_terrain_bytes.resize(mw * mh * 4)
	for my in range(mh):
		var gy := my * 2
		for mx in range(mw):
			var gx := mx * 2
			var o := (my * mw + mx) * 4
			var idx := gy * gw + gx
			var e := world_data.elev_grid[idx]
			var b := world_data.biome_grid[idx]
			var c: Color
			if e < WorldMapData.SEA_LEVEL:
				var depth := clampf((WorldMapData.SEA_LEVEL - e) * 2.6, 0.0, 1.0)
				c = Color(0.24, 0.56, 0.61).lerp(Color(0.09, 0.22, 0.34), depth)
			else:
				var elev_a := clampf((e - WorldMapData.SEA_LEVEL) * 2.2, 0.0, 1.0)
				var low := Color(0.44, 0.54, 0.36).lerp(Color(0.72, 0.60, 0.39), smoothstep(0.2, 0.55, b))
				if b > 0.62:
					low = Color(0.32, 0.53, 0.34)
				c = low.lerp(Color(0.56, 0.50, 0.40), elev_a)
			_minimap_terrain_bytes[o] = clampi(int(c.r * 255.0), 0, 255)
			_minimap_terrain_bytes[o + 1] = clampi(int(c.g * 255.0), 0, 255)
			_minimap_terrain_bytes[o + 2] = clampi(int(c.b * 255.0), 0, 255)
			_minimap_terrain_bytes[o + 3] = 255

static func _fill_minimap_parchment(bytes: PackedByteArray) -> void:
	# Matches Color(0.79, 0.72, 0.59, 1.0) quantized via int(c * 255.0)
	var i := 0
	var n := bytes.size()
	while i < n:
		bytes[i] = 201
		bytes[i + 1] = 183
		bytes[i + 2] = 150
		bytes[i + 3] = 255
		i += 4

func refresh_minimap(fog_img: Image) -> void:
	var gw := WorldMapData.GRID_W
	var gh := WorldMapData.GRID_H
	var mw := gw / 2
	var mh := gh / 2
	if not fog_enabled:
		if not _minimap_showing_full_terrain:
			_minimap_img.set_data(mw, mh, false, Image.FORMAT_RGBA8, _minimap_terrain_bytes)
			_minimap_tex.update(_minimap_img)
			_minimap_showing_full_terrain = true
			_chart_dirty = true
		return
	_minimap_showing_full_terrain = false
	var use_raw := fog_img.get_format() == Image.FORMAT_R8
	var fog_bytes := fog_img.get_data() if use_raw else PackedByteArray()
	for my in range(mh):
		var gy := my * 2
		var row_fog := gy * gw
		var row_o := my * mw * 4
		for mx in range(mw):
			var gx := mx * 2
			var o := row_o + mx * 4
			var revealed := (fog_bytes[row_fog + gx] >= 57) if use_raw else (fog_img.get_pixel(gx, gy).r >= 0.22)
			if not revealed:
				_minimap_bytes[o] = 201
				_minimap_bytes[o + 1] = 183
				_minimap_bytes[o + 2] = 150
				_minimap_bytes[o + 3] = 255
			else:
				_minimap_bytes[o] = _minimap_terrain_bytes[o]
				_minimap_bytes[o + 1] = _minimap_terrain_bytes[o + 1]
				_minimap_bytes[o + 2] = _minimap_terrain_bytes[o + 2]
				_minimap_bytes[o + 3] = 255
	_minimap_img.set_data(mw, mh, false, Image.FORMAT_RGBA8, _minimap_bytes)
	_minimap_tex.update(_minimap_img)
	_chart_dirty = true

func refresh_minimap_rect(fog_img: Image, dirty_grid_rect: Rect2i) -> void:
	if not fog_enabled:
		refresh_minimap(fog_img)
		return
	if not dirty_grid_rect.has_area() or _minimap_showing_full_terrain:
		refresh_minimap(fog_img)
		return
	var gw := WorldMapData.GRID_W
	var gh := WorldMapData.GRID_H
	var mw := gw / 2
	var mh := gh / 2
	var x0 := clampi(dirty_grid_rect.position.x / 2, 0, mw - 1)
	var y0 := clampi(dirty_grid_rect.position.y / 2, 0, mh - 1)
	var x1 := clampi((dirty_grid_rect.end.x + 1) / 2, 0, mw)
	var y1 := clampi((dirty_grid_rect.end.y + 1) / 2, 0, mh)
	var use_raw := fog_img.get_format() == Image.FORMAT_R8
	var fog_bytes := fog_img.get_data() if use_raw else PackedByteArray()
	var changed := false
	for my in range(y0, y1):
		var gy := my * 2
		var row_fog := gy * gw
		var row_o := my * mw * 4
		for mx in range(x0, x1):
			var gx := mx * 2
			var o := row_o + mx * 4
			var revealed := (fog_bytes[row_fog + gx] >= 57) if use_raw else (fog_img.get_pixel(gx, gy).r >= 0.22)
			var nr: int = _minimap_terrain_bytes[o] if revealed else 201
			var ng: int = _minimap_terrain_bytes[o + 1] if revealed else 183
			var nb: int = _minimap_terrain_bytes[o + 2] if revealed else 150
			if _minimap_bytes[o] != nr or _minimap_bytes[o + 1] != ng or _minimap_bytes[o + 2] != nb:
				_minimap_bytes[o] = nr
				_minimap_bytes[o + 1] = ng
				_minimap_bytes[o + 2] = nb
				_minimap_bytes[o + 3] = 255
				changed = true
	if changed:
		_minimap_img.set_data(mw, mh, false, Image.FORMAT_RGBA8, _minimap_bytes)
		_minimap_tex.update(_minimap_img)
		_chart_dirty = true

func update_hud(dt: float) -> void:
	var toast_changed := false
	if toast_timer > 0.0:
		toast_timer = maxf(0.0, toast_timer - dt)
		toast_changed = true
	if _sea_hud_visible and not chart_open:
		var sig := "%d|%d|%d|%d|%d|%d|%d|%d|%d|%d|%s|%s|%s|%s|%d|%d|%d|%d|%s" % [
			int(round(ship_heading * 100.0)),
			int(round(ship_knots * 10.0)),
			int(round(wind_angle * 100.0)),
			int(round(wind_knots)),
			int(round(current_angle * 100.0)),
			int(round(current_knots * 10.0)),
			day_num,
			int(round(hull_hp)),
			int(round(morale)),
			silver,
			point_of_sail,
			region_name,
			alert_banner,
			String(approaching_port.get("id", "")),
			int(round(ship_uv.x * 1000.0)),
			int(round(ship_uv.y * 1000.0)),
			discovered_count,
			wonders_count,
			time_label,
		]
		if toast_changed or sig != _hud_telemetry_sig:
			_hud_telemetry_sig = sig
			_hud_draw.queue_redraw()
	if chart_open and _chart_dirty:
		_chart_dirty = false
		_full_chart_panel.queue_redraw()

static func angle_to_compass(rad: float) -> String:
	var dirs := ["E", "SE", "S", "SW", "W", "NW", "N", "NE"]
	return dirs[posmod(int(round(rad / (PI * 0.25))), 8)]

# --- Custom-Drawn Brass Instruments, Survival Gauges, & Mini-Chart ---
class _HudCanvas extends Control:
	var hud: SeaHud
	func _init(p_hud: SeaHud) -> void:
		hud = p_hud

	func _draw_bar(pos: Vector2, sz: Vector2, frac: float, col: Color) -> void:
		draw_rect(Rect2(pos, sz), Color(0.05, 0.05, 0.06, 0.9), true)
		draw_rect(Rect2(pos, Vector2(sz.x * clampf(frac, 0.0, 1.0), sz.y)), col, true)
		draw_rect(Rect2(pos, sz), Color(0.55, 0.46, 0.28, 0.65), false, 1.0)

	func _draw() -> void:
		var vp := get_viewport_rect().size
		var font := ThemeDB.fallback_font

		# 1. TOP-LEFT: Brass Compass, Wind Rose & Current Readout
		var c_pos := Vector2(70.0, 74.0)
		var r := 50.0
		var plate := Rect2(18.0, 18.0, 376.0, 112.0)
		draw_rect(plate, Color(0.09, 0.08, 0.07, 0.86), true)
		draw_rect(plate, Color(0.72, 0.58, 0.32, 0.92), false, 1.8)

		draw_circle(c_pos, r + 3.0, Color(0.74, 0.59, 0.32))
		draw_circle(c_pos, r, Color(0.10, 0.13, 0.16))
		draw_arc(c_pos, r - 4.0, 0.0, TAU, 48, Color(0.42, 0.36, 0.24, 0.7), 1.2, true)
		for i in range(8):
			var a := float(i) * PI * 0.25
			var inner := r - (10.0 if i % 2 == 0 else 6.0)
			draw_line(c_pos + Vector2(cos(a), sin(a)) * inner, c_pos + Vector2(cos(a), sin(a)) * (r - 2.0), Color(0.76, 0.66, 0.44), 1.5 if i % 2 == 0 else 1.0)
		draw_string(font, c_pos + Vector2(-4, -r + 16), "N", HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(0.95, 0.84, 0.54))
		draw_string(font, c_pos + Vector2(-4, r - 7), "S", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(0.72, 0.68, 0.58))
		draw_string(font, c_pos + Vector2(r - 14, 4), "E", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(0.72, 0.68, 0.58))
		draw_string(font, c_pos + Vector2(-r + 7, 4), "W", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(0.72, 0.68, 0.58))

		# Ocean Current Arrow (aqua inner arrow when riding a current!)
		if hud.current_knots >= 0.45:
			var cv := Vector2(cos(hud.current_angle), sin(hud.current_angle))
			var cp := Vector2(-cv.y, cv.x)
			var c_tip := c_pos + cv * (r - 16.0)
			draw_line(c_pos - cv * 14.0, c_tip, Color(0.42, 0.88, 0.92, 0.90), 2.2, true)
			draw_colored_polygon(PackedVector2Array([c_tip + cv * 5.0, c_tip - cv * 4.0 + cp * 4.0, c_tip - cv * 4.0 - cp * 4.0]), Color(0.42, 0.88, 0.92))

		# Live Wind Vane Arrow (gold)
		var wv := Vector2(cos(hud.wind_angle), sin(hud.wind_angle))
		var wp := Vector2(-wv.y, wv.x)
		var w_tip := c_pos + wv * (r - 11.0)
		draw_line(c_pos - wv * (r - 17.0), w_tip, Color(0.96, 0.78, 0.32, 0.92), 2.4, true)
		draw_colored_polygon(PackedVector2Array([w_tip + wv * 5.0, w_tip - wv * 5.0 + wp * 5.0, w_tip - wv * 5.0 - wp * 5.0]), Color(0.96, 0.78, 0.32))

		# Ship Heading Needle (crimson bow)
		var sv := Vector2(cos(hud.ship_heading), sin(hud.ship_heading))
		var sp := Vector2(-sv.y, sv.x)
		draw_colored_polygon(PackedVector2Array([c_pos + sv * 26.0, c_pos + sp * 4.5, c_pos - sp * 4.5]), Color(0.90, 0.26, 0.22))
		draw_colored_polygon(PackedVector2Array([c_pos - sv * 17.0, c_pos + sp * 3.2, c_pos - sp * 3.2]), Color(0.84, 0.82, 0.74))
		draw_circle(c_pos, 3.8, Color(0.92, 0.79, 0.45))

		var tx := 134.0
		draw_string(font, Vector2(tx, 39.0), hud.region_name, HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color(0.96, 0.90, 0.76))
		var pos_col := Color(0.98, 0.46, 0.34) if hud.point_of_sail.begins_with("IN IRONS") else Color(0.64, 0.88, 0.82)
		draw_string(font, Vector2(tx, 60.0), "%.1f kn  ·  %s" % [hud.ship_knots, hud.point_of_sail], HORIZONTAL_ALIGNMENT_LEFT, -1, 13, pos_col)
		draw_string(font, Vector2(tx, 80.0), "Wind: %.0f kn %s  (%s)" % [hud.wind_knots, SeaHud.angle_to_compass(hud.wind_angle), hud.wind_belt], HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color(0.96, 0.80, 0.40))
		var cur_line := "Current: Calm"
		var cur_col := Color(0.64, 0.72, 0.74)
		if hud.current_knots >= 0.45:
			cur_line = "Current: %.1f kn %s%s" % [hud.current_knots, SeaHud.angle_to_compass(hud.current_angle), (" · " + hud.current_name) if not hud.current_name.is_empty() else ""]
			cur_col = Color(0.46, 0.90, 0.94)
		draw_string(font, Vector2(tx, 100.0), cur_line, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, cur_col)
		draw_string(font, Vector2(tx, 118.0), "Heading: %s" % SeaHud.angle_to_compass(hud.ship_heading), HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(0.74, 0.72, 0.66))

		# 2. TOP-RIGHT: Voyage Chronicle, Cargo Hold & Survival Gauges
		var tr_w := 346.0
		var tr_rect := Rect2(vp.x - tr_w - 18.0, 18.0, tr_w, 146.0)
		draw_rect(tr_rect, Color(0.09, 0.08, 0.07, 0.86), true)
		draw_rect(tr_rect, Color(0.72, 0.58, 0.32, 0.92), false, 1.8)
		var rx := tr_rect.position.x + 14.0
		var spd_tag := "  [%dx]" % int(hud.speed_mult) if hud.speed_mult > 1.2 else ""
		var rat_tag := "  [HALF RAT.]" if hud.half_rations else ""
		draw_string(font, Vector2(rx, 39.0), "Day %d  ·  %s%s" % [hud.day_num, hud.time_label, spd_tag], HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color(0.96, 0.90, 0.76))
		draw_string(font, Vector2(rx, 57.0), "%s   ·   %d silver   ·   Cargo %.0f/%.0ft" % [hud.ship_name, hud.silver, hud.cargo_used, hud.cargo_cap], HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(0.86, 0.74, 0.44))

		# Hull & Morale bars
		var hull_f := hud.hull_hp / maxf(hud.hull_max, 1.0)
		var hull_c := Color(0.86, 0.28, 0.24) if hull_f < 0.35 else (Color(0.92, 0.72, 0.30) if hull_f < 0.65 else Color(0.46, 0.78, 0.56))
		draw_string(font, Vector2(rx, 76.0), "Hull %d/%d" % [int(round(hud.hull_hp)), int(round(hud.hull_max))], HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(0.84, 0.82, 0.74))
		_draw_bar(Vector2(rx + 84.0, 67.0), Vector2(74.0, 9.0), hull_f, hull_c)

		var mor_f := hud.morale / 100.0
		var mor_c := Color(0.86, 0.28, 0.24) if mor_f < 0.35 else Color(0.84, 0.70, 0.34)
		draw_string(font, Vector2(rx + 170.0, 76.0), "Morale %d%%" % int(round(hud.morale)), HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(0.84, 0.82, 0.74))
		_draw_bar(Vector2(rx + 244.0, 67.0), Vector2(72.0, 9.0), mor_f, mor_c)

		# Water & Food survival bars
		var wat_f := hud.water_days / maxf(hud.max_supplies, 1.0)
		var wat_c := Color(0.90, 0.26, 0.22) if hud.water_days <= 4.0 else Color(0.32, 0.74, 0.88)
		draw_string(font, Vector2(rx, 96.0), "Water %dd" % int(ceil(hud.water_days)), HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(0.76, 0.90, 0.96))
		_draw_bar(Vector2(rx + 84.0, 87.0), Vector2(74.0, 9.0), wat_f, wat_c)

		var fod_f := hud.food_days / maxf(hud.max_supplies, 1.0)
		var fod_c := Color(0.90, 0.26, 0.22) if hud.food_days <= 4.0 else Color(0.82, 0.62, 0.32)
		draw_string(font, Vector2(rx + 170.0, 96.0), "Food %dd" % int(ceil(hud.food_days)), HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(0.94, 0.86, 0.70))
		_draw_bar(Vector2(rx + 244.0, 87.0), Vector2(72.0, 9.0), fod_f, fod_c)

		draw_string(font, Vector2(rx, 117.0), "Crew %d/%d  ·  Ports %d/%d  ·  Wonders %d/%d%s" % [hud.crew, hud.crew_max, hud.discovered_count, hud.total_ports, hud.wonders_count, hud.total_wonders, rat_tag], HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(0.80, 0.76, 0.66))
		var ctr_note := "Contracts: %d active  ·  [Q] Spyglass  ·  [F5] Save" % hud.active_contracts_count
		draw_string(font, Vector2(rx, 136.0), ctr_note, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(0.64, 0.86, 0.74) if hud.active_contracts_count > 0 else Color(0.66, 0.63, 0.56))
		draw_string(font, Vector2(rx, 152.0), "[R] Rations  ·  [Space] Reef Sails  ·  [Tab] 1x/2x/3x", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(0.60, 0.58, 0.52))

		# 3. BOTTOM-RIGHT: Live Framed Mini-Chart
		var mm_w := 224.0
		var mm_h := 168.0
		var mm_rect := Rect2(vp.x - mm_w - 18.0, vp.y - mm_h - 18.0, mm_w, mm_h)
		draw_rect(Rect2(mm_rect.position - Vector2(4, 4), mm_rect.size + Vector2(8, 8)), Color(0.11, 0.09, 0.07, 0.92), true)
		draw_texture_rect(hud._minimap_tex, mm_rect, false)
		draw_rect(mm_rect, Color(0.74, 0.60, 0.34, 0.95), false, 2.0)

		for p in hud.world_data.ports:
			if not bool(p.get("discovered", false)) and hud.fog_enabled:
				continue
			var puv := hud.world_data.world_to_uv(p["town_pos"])
			var mp := mm_rect.position + Vector2(puv.x * mm_w, puv.y * mm_h)
			draw_circle(mp, 2.8, Color(0.98, 0.82, 0.36))
			draw_circle(mp, 1.3, Color(0.24, 0.14, 0.08))

		# Sighted storms on mini-chart
		if hud.storm_system != null:
			for st in hud.storm_system.storms:
				if not bool(st["visible_to_player"]) and hud.fog_enabled:
					continue
				var suv_st := hud.world_data.world_to_uv(st["pos"])
				var sm := mm_rect.position + Vector2(suv_st.x * mm_w, suv_st.y * mm_h)
				draw_circle(sm, 4.5, Color(0.45, 0.56, 0.68, 0.55))

		var sp_mm := mm_rect.position + Vector2(hud.ship_uv.x * mm_w, hud.ship_uv.y * mm_h)
		draw_circle(sp_mm, 4.5, Color(0.96, 0.25, 0.20))
		draw_circle(sp_mm, 2.0, Color(1.0, 0.96, 0.86))
		draw_string(font, Vector2(mm_rect.position.x + 8.0, mm_rect.position.y + mm_h - 6.0), "[M] Full Chart", HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(0.98, 0.94, 0.84, 0.9))

		# 4. TOP-CENTER: Storm / Pirate Danger Alert OR Discovery Toast
		var top_msg := hud.alert_banner
		var is_danger := hud.alert_is_danger
		var top_alpha := 1.0
		if top_msg.is_empty() and hud.toast_timer > 0.0 and not hud.toast_text.is_empty():
			top_msg = hud.toast_text
			is_danger = false
			top_alpha = clampf(hud.toast_timer, 0.0, 1.0)
		if not top_msg.is_empty() and not hud.chart_open and not hud.harbour_open and not hud.encounter_open:
			var tsz := font.get_string_size(top_msg, HORIZONTAL_ALIGNMENT_CENTER, -1, 15)
			var tw := tsz.x + 36.0
			var trect := Rect2((vp.x - tw) * 0.5, 22.0, tw, 34.0)
			var bg := Color(0.24, 0.08, 0.07, 0.92 * top_alpha) if is_danger else Color(0.13, 0.10, 0.07, 0.90 * top_alpha)
			var brd := Color(0.95, 0.34, 0.28, 0.95 * top_alpha) if is_danger else Color(0.92, 0.75, 0.38, 0.95 * top_alpha)
			var fg := Color(1.0, 0.86, 0.82, top_alpha) if is_danger else Color(0.99, 0.94, 0.78, top_alpha)
			draw_rect(trect, bg, true)
			draw_rect(trect, brd, false, 1.8)
			draw_string(font, Vector2(trect.position.x + 18.0, trect.position.y + 22.0), top_msg, HORIZONTAL_ALIGNMENT_LEFT, -1, 15, fg)

		# 5. BOTTOM-CENTER: Contextual Harbour Dock Prompt
		if not hud.approaching_port.is_empty() and not hud.harbour_open and not hud.chart_open and not hud.encounter_open:
			var msg := "Entering %s Harbour  —  Press [E] to Drop Anchor" % String(hud.approaching_port.get("name", "Port"))
			var sz := font.get_string_size(msg, HORIZONTAL_ALIGNMENT_CENTER, -1, 16)
			var bw := sz.x + 36.0
			var brect := Rect2((vp.x - bw) * 0.5, vp.y - 86.0, bw, 38.0)
			draw_rect(brect, Color(0.14, 0.11, 0.08, 0.92), true)
			draw_rect(brect, Color(0.94, 0.76, 0.38, 0.95), false, 2.0)
			draw_string(font, Vector2(brect.position.x + 18.0, brect.position.y + 24.5), msg, HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color(0.98, 0.93, 0.78))

		# 6. BOTTOM-LEFT: Subtle 1-line controls legend
		var hint := "WASD / Click Sea: Sail  ·  Q: Spyglass  ·  Space: Reef/Anchor  ·  R: Rations  ·  Tab: 1x-3x  ·  M: Atlas  ·  F5: Save  ·  Esc: Log"
		var hsz := font.get_string_size(hint, HORIZONTAL_ALIGNMENT_LEFT, -1, 11)
		var hrect := Rect2(18.0, vp.y - 36.0, hsz.x + 18.0, 22.0)
		draw_rect(hrect, Color(0.08, 0.07, 0.06, 0.74), true)
		draw_string(font, Vector2(27.0, vp.y - 21.0), hint, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(0.84, 0.80, 0.72, 0.92))

# --- Full World Sea Atlas Overlay (M) ---
class _FullChartCanvas extends Control:
	var hud: SeaHud
	func _init(p_hud: SeaHud) -> void:
		hud = p_hud

	func _draw() -> void:
		var vp := get_viewport_rect().size
		var font := ThemeDB.fallback_font
		draw_rect(Rect2(Vector2.ZERO, vp), Color(0.05, 0.07, 0.09, 0.88), true)

		var aspect := float(WorldMapData.GRID_W) / float(WorldMapData.GRID_H)
		var ch := vp.y - 140.0
		var cw := minf(ch * aspect, vp.x - 140.0)
		ch = cw / aspect
		var rect := Rect2((vp.x - cw) * 0.5, (vp.y - ch) * 0.5 - 12.0, cw, ch)

		draw_rect(Rect2(rect.position - Vector2(10, 10), rect.size + Vector2(20, 20)), Color(0.14, 0.11, 0.08, 0.98), true)
		draw_rect(Rect2(rect.position - Vector2(10, 10), rect.size + Vector2(20, 20)), Color(0.78, 0.62, 0.34), false, 2.4)
		draw_texture_rect(hud._minimap_tex, rect, false)
		draw_rect(rect, Color(0.45, 0.35, 0.22), false, 1.5)

		var title := "ATLAS OF THE KNOWN SEAS  —  PORTS %d/%d  ·  WONDERS %d/%d  ·  GREEN RING: CONTRACT TARGET" % [
			hud.discovered_count, hud.total_ports, hud.wonders_count, hud.total_wonders
		]
		var tsz := font.get_string_size(title, HORIZONTAL_ALIGNMENT_CENTER, -1, 16)
		draw_string(font, Vector2((vp.x - tsz.x) * 0.5, rect.position.y - 20.0), title, HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color(0.95, 0.88, 0.72))

		# Draw all 4 Ocean Current Highways as flowing aqua-blue arrows on the Atlas!
		for st in hud.world_data.current_streams:
			var pts: PackedVector2Array = st["points"]
			var cpts := PackedVector2Array()
			for wp in pts:
				var uv := hud.world_data.world_to_uv(wp)
				cpts.append(rect.position + Vector2(uv.x * cw, uv.y * ch))
			if cpts.size() >= 2:
				draw_polyline(cpts, Color(0.42, 0.86, 0.92, 0.42), 3.0, true)
				for i in range(cpts.size() - 1):
					var mid := cpts[i].lerp(cpts[i + 1], 0.55)
					var dir := (cpts[i + 1] - cpts[i]).normalized()
					var perp := Vector2(-dir.y, dir.x)
					draw_colored_polygon(PackedVector2Array([mid + dir * 7.0, mid - dir * 4.0 + perp * 4.5, mid - dir * 4.0 - perp * 4.5]), Color(0.50, 0.92, 0.96, 0.68))

		# Sighted active storms on Atlas
		if hud.storm_system != null:
			for st in hud.storm_system.storms:
				if not bool(st["visible_to_player"]) and hud.fog_enabled:
					continue
				var suv := hud.world_data.world_to_uv(st["pos"])
				var sp_st := rect.position + Vector2(suv.x * cw, suv.y * ch)
				var rad_px := (float(st["radius"]) / WorldMapData.WORLD_W) * cw
				draw_circle(sp_st, rad_px, Color(0.48, 0.58, 0.72, 0.24))
				draw_arc(sp_st, rad_px, 0.0, TAU, 24, Color(0.72, 0.82, 0.94, 0.62), 1.4, true)
				draw_string(font, sp_st + Vector2(-18.0, 4.0), "STORM", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(0.84, 0.90, 0.98, 0.85))

		# Ornate Compass Rose
		var rose := rect.position + Vector2(cw * 0.085, ch * 0.865)
		draw_arc(rose, 28.0, 0.0, TAU, 36, Color(0.88, 0.74, 0.44, 0.55), 1.4, true)
		draw_arc(rose, 22.0, 0.0, TAU, 36, Color(0.88, 0.74, 0.44, 0.30), 1.0, true)
		for k in range(8):
			var ang := float(k) * PI * 0.25
			var tip_len := 26.0 if k % 2 == 0 else 17.0
			var side_w := 4.5 if k % 2 == 0 else 3.0
			var vd := Vector2(cos(ang), sin(ang))
			var vp_r := Vector2(-vd.y, vd.x)
			var col_r := Color(0.94, 0.78, 0.42, 0.78) if k == 6 else Color(0.86, 0.76, 0.52, 0.55)
			draw_colored_polygon(PackedVector2Array([rose + vd * tip_len, rose + vp_r * side_w, rose - vp_r * side_w]), col_r)
		draw_string(font, rose + Vector2(-4, -32), "N", HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(0.96, 0.86, 0.58, 0.88))

		# Region captions
		var regions := [
			["NORTH ATLANTIC", Vector2(0.14, 0.37)],
			["MEDITERRANEAN SEA", Vector2(0.41, 0.29)],
			["WEST AFRICAN COAST", Vector2(0.29, 0.70)],
			["EAST INDIES", Vector2(0.75, 0.31)],
			["SOUTH SEAS", Vector2(0.76, 0.74)],
		]
		for reg in regions:
			var rp := rect.position + Vector2(reg[1].x * cw, reg[1].y * ch)
			var rsz := font.get_string_size(reg[0], HORIZONTAL_ALIGNMENT_CENTER, -1, 13)
			draw_string(font, rp - Vector2(rsz.x * 0.5, 0), reg[0], HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color(0.96, 0.91, 0.76, 0.52))

		# Charted World Discoveries (golden stars on Atlas!)
		for d in hud.world_data.discoveries:
			if not bool(d.get("discovered", false)) and hud.fog_enabled:
				continue
			var duv := hud.world_data.world_to_uv(d["world_pos"])
			var dp := rect.position + Vector2(duv.x * cw, duv.y * ch)
			var star_col := Color(0.98, 0.86, 0.34, 0.95) if bool(d.get("discovered", false)) else Color(0.84, 0.72, 0.38, 0.42)
			draw_circle(dp, 3.6, star_col)
			draw_arc(dp, 6.0, 0.0, TAU, 16, Color(star_col.r, star_col.g, star_col.b, 0.45), 1.1, true)

		# Collect active contract destination port IDs for emerald Atlas beacons
		var contract_dests: Array[String] = []
		if hud.economy != null:
			for c in hud.economy.active_contracts:
				contract_dests.append(String(c.get("dest_port_id", "")))

		# Discovered ports with clean non-overlapping labels
		for p in hud.world_data.ports:
			var is_target := contract_dests.has(String(p["id"]))
			if not bool(p.get("discovered", false)) and hud.fog_enabled and not is_target:
				continue
			var puv := hud.world_data.world_to_uv(p["town_pos"])
			var mp := rect.position + Vector2(puv.x * cw, puv.y * ch)
			if is_target:
				draw_arc(mp, 10.5, 0.0, TAU, 24, Color(0.36, 0.94, 0.56, 0.92), 2.2, true)
			draw_circle(mp, 5.2, Color(0.98, 0.82, 0.36))
			draw_circle(mp, 2.3, Color(0.22, 0.13, 0.08))
			var pname: String = p["name"]
			var psz := font.get_string_size(pname, HORIZONTAL_ALIGNMENT_LEFT, -1, 12)
			var side: String = String(p.get("label_side", "R"))
			var lpos := mp + Vector2(8.0, 4.5)
			match side:
				"L": lpos = mp + Vector2(-psz.x - 8.0, 4.5)
				"T": lpos = mp + Vector2(-psz.x * 0.5, -10.0)
				"B": lpos = mp + Vector2(-psz.x * 0.5, 18.0)
			draw_string(font, lpos + Vector2(1, 1), pname, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color(0.06, 0.08, 0.10, 0.85))
			draw_string(font, lpos, pname, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color(0.99, 0.95, 0.84))

		# Player ship arrow
		var sp := rect.position + Vector2(hud.ship_uv.x * cw, hud.ship_uv.y * ch)
		var sv := Vector2(cos(hud.ship_heading), sin(hud.ship_heading))
		var perp := Vector2(-sv.y, sv.x)
		draw_circle(sp, 9.0, Color(0.96, 0.25, 0.20, 0.30))
		draw_colored_polygon(PackedVector2Array([sp + sv * 9.0, sp - sv * 6.0 + perp * 5.0, sp - sv * 6.0 - perp * 5.0]), Color(0.98, 0.28, 0.22))
