class_name CaptainSelect
extends CanvasLayer

# Milestone 4: Iconic New Horizons Opening Title & 6-Captain Selection Screen!
# Full-bleed Salt Road painterly harbour backdrop, Continue Last Voyage shortcut,
# and 6 playable canonical captains with bespoke portraits, home ports, starting
# vessels, silver, and distinct gameplay hooks.

signal new_voyage_requested(captain_id: String)
signal continue_save_requested(slot_name: String)

var world_data: WorldMapData
var selected_idx: int = 0
var _card_buttons: Array[Button] = []
var _bg_rect: TextureRect
var _detail_portrait: TextureRect
var _detail_name: Label
var _detail_title: Label
var _detail_stats: Label
var _detail_bio: Label
var _start_btn: Button
var _continue_btn: Button
var _latest_save_slot: String = ""
var _art_cache: Dictionary = {}

func setup(p_world: WorldMapData) -> void:
	world_data = p_world
	layer = 30

	var root := Control.new()
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(root)

	# 1. Full-bleed painted Salt Road harbour backdrop (switches live to each Captain's bespoke home port!)
	_bg_rect = TextureRect.new()
	_bg_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	_bg_rect.texture = _load_art("res://assets/art/ports/port_porto_novo.png")
	if _bg_rect.texture == null:
		_bg_rect.texture = _load_art("res://assets/art/quays/quay_med_day.png")
	_bg_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_bg_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	root.add_child(_bg_rect)

	var scrim := ColorRect.new()
	scrim.set_anchors_preset(Control.PRESET_FULL_RECT)
	scrim.color = Color(0.05, 0.045, 0.038, 0.68)
	root.add_child(scrim)

	# 2. Centered Brass-Framed Master Container
	var margin := MarginContainer.new()
	margin.set_anchors_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 42)
	margin.add_theme_constant_override("margin_right", 42)
	margin.add_theme_constant_override("margin_top", 26)
	margin.add_theme_constant_override("margin_bottom", 24)
	root.add_child(margin)

	var vbox := VBoxContainer.new()
	vbox.add_theme_constant_override("separation", 12)
	margin.add_child(vbox)

	# Title Banner & Continue Bar
	var top_row := HBoxContainer.new()
	top_row.add_theme_constant_override("separation", 14)
	vbox.add_child(top_row)

	var title_box := VBoxContainer.new()
	title_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	top_row.add_child(title_box)

	var sub := Label.new()
	sub.text = "AGE OF SAIL  ·  TRADE, EXPLORATION & HIGH SEAS"
	sub.add_theme_font_size_override("font_size", 12)
	sub.add_theme_color_override("font_color", Color(0.92, 0.76, 0.42))
	title_box.add_child(sub)

	var main_t := Label.new()
	main_t.text = "PORTLIGHT HORIZONS"
	main_t.add_theme_font_size_override("font_size", 36)
	main_t.add_theme_color_override("font_color", Color(0.99, 0.95, 0.84))
	title_box.add_child(main_t)

	_continue_btn = Button.new()
	_continue_btn.custom_minimum_size = Vector2(310, 52)
	_style_btn(_continue_btn, true)
	_continue_btn.pressed.connect(func():
		if not _latest_save_slot.is_empty():
			continue_save_requested.emit(_latest_save_slot)
	)
	top_row.add_child(_continue_btn)
	_refresh_continue_button()

	# 3. Six Playable Captain Cards Grid (3x2)
	var pick_lbl := Label.new()
	pick_lbl.text = "Choose Your Captain — Every Captain Launches From Their Own Home Port, Vessel & Specialty:"
	pick_lbl.add_theme_font_size_override("font_size", 14)
	pick_lbl.add_theme_color_override("font_color", Color(0.94, 0.88, 0.72))
	vbox.add_child(pick_lbl)

	var grid := GridContainer.new()
	grid.columns = 3
	grid.add_theme_constant_override("h_separation", 12)
	grid.add_theme_constant_override("v_separation", 10)
	grid.size_flags_vertical = Control.SIZE_EXPAND_FILL
	vbox.add_child(grid)

	_card_buttons.clear()
	for idx in range(world_data.captains.size()):
		var c: Dictionary = world_data.captains[idx]
		var card_btn := Button.new()
		card_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		card_btn.size_flags_vertical = Control.SIZE_EXPAND_FILL
		card_btn.custom_minimum_size = Vector2(0, 146)
		var cap_i := idx
		card_btn.pressed.connect(func(): _select_captain(cap_i))
		grid.add_child(card_btn)
		_card_buttons.append(card_btn)

		var inner := MarginContainer.new()
		inner.set_anchors_preset(Control.PRESET_FULL_RECT)
		inner.mouse_filter = Control.MOUSE_FILTER_IGNORE
		inner.add_theme_constant_override("margin_left", 10)
		inner.add_theme_constant_override("margin_right", 10)
		inner.add_theme_constant_override("margin_top", 10)
		inner.add_theme_constant_override("margin_bottom", 10)
		card_btn.add_child(inner)

		var hb := HBoxContainer.new()
		hb.mouse_filter = Control.MOUSE_FILTER_IGNORE
		hb.add_theme_constant_override("separation", 12)
		inner.add_child(hb)

		var pf := PanelContainer.new()
		pf.custom_minimum_size = Vector2(106, 120)
		pf.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var ps := StyleBoxFlat.new()
		ps.bg_color = Color(0.10, 0.09, 0.08)
		ps.border_color = Color(0.86, 0.70, 0.38, 0.92)
		ps.set_border_width_all(2)
		ps.set_corner_radius_all(4)
		ps.set_content_margin_all(2)
		pf.add_theme_stylebox_override("panel", ps)
		hb.add_child(pf)

		var ptr := TextureRect.new()
		ptr.mouse_filter = Control.MOUSE_FILTER_IGNORE
		ptr.texture = _load_art("res://assets/art/portraits/%s.png" % String(c.get("portrait_id", "char_lorenzo_merchant")))
		ptr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		ptr.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
		ptr.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		ptr.size_flags_vertical = Control.SIZE_EXPAND_FILL
		pf.add_child(ptr)

		var tv := VBoxContainer.new()
		tv.mouse_filter = Control.MOUSE_FILTER_IGNORE
		tv.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		tv.add_theme_constant_override("separation", 3)
		hb.add_child(tv)

		var nl := Label.new()
		nl.text = String(c["name"])
		nl.add_theme_font_size_override("font_size", 17)
		nl.add_theme_color_override("font_color", Color(0.99, 0.95, 0.84))
		tv.add_child(nl)

		var rl := Label.new()
		rl.text = String(c["title"])
		rl.add_theme_font_size_override("font_size", 12)
		rl.add_theme_color_override("font_color", Color(0.92, 0.76, 0.42))
		tv.add_child(rl)

		var home_p := world_data.get_port_by_id(String(c.get("home_port", "porto_novo")))
		var ship_nm := _ship_name_by_id(String(c.get("start_ship_id", "trade_brigantine")))
		var sl := Label.new()
		sl.text = "%s (%s)\n%s  ·  %ds" % [
			String(home_p.get("name", "Porto Novo")),
			String(home_p.get("region", "Mediterranean")),
			ship_nm,
			int(c.get("start_silver", 700))
		]
		sl.add_theme_font_size_override("font_size", 11)
		sl.add_theme_color_override("font_color", Color(0.74, 0.90, 0.84))
		tv.add_child(sl)

		var bl := Label.new()
		bl.text = String(c.get("bio", ""))
		bl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		bl.add_theme_font_size_override("font_size", 11)
		bl.add_theme_color_override("font_color", Color(0.84, 0.80, 0.72))
		tv.add_child(bl)

	# 4. Selected Captain Charter Footer & Sail Launch Button
	var foot_panel := PanelContainer.new()
	var fp_st := StyleBoxFlat.new()
	fp_st.bg_color = Color(0.095, 0.084, 0.070, 0.95)
	fp_st.border_color = Color(0.84, 0.68, 0.36, 0.94)
	fp_st.set_border_width_all(2)
	fp_st.set_corner_radius_all(6)
	fp_st.content_margin_left = 16
	fp_st.content_margin_right = 16
	fp_st.content_margin_top = 12
	fp_st.content_margin_bottom = 12
	foot_panel.add_theme_stylebox_override("panel", fp_st)
	vbox.add_child(foot_panel)

	var foot_hb := HBoxContainer.new()
	foot_hb.add_theme_constant_override("separation", 16)
	foot_panel.add_child(foot_hb)

	var dpf := PanelContainer.new()
	dpf.custom_minimum_size = Vector2(78, 78)
	var dps := StyleBoxFlat.new()
	dps.border_color = Color(0.92, 0.76, 0.38)
	dps.set_border_width_all(2)
	dps.set_content_margin_all(2)
	dpf.add_theme_stylebox_override("panel", dps)
	foot_hb.add_child(dpf)

	_detail_portrait = TextureRect.new()
	_detail_portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_detail_portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	_detail_portrait.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_detail_portrait.size_flags_vertical = Control.SIZE_EXPAND_FILL
	dpf.add_child(_detail_portrait)

	var dv := VBoxContainer.new()
	dv.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	dv.add_theme_constant_override("separation", 2)
	foot_hb.add_child(dv)

	_detail_name = Label.new()
	_detail_name.add_theme_font_size_override("font_size", 18)
	_detail_name.add_theme_color_override("font_color", Color(0.99, 0.95, 0.84))
	dv.add_child(_detail_name)

	_detail_title = Label.new()
	_detail_title.add_theme_font_size_override("font_size", 12)
	_detail_title.add_theme_color_override("font_color", Color(0.68, 0.90, 0.82))
	dv.add_child(_detail_title)

	_detail_stats = Label.new()
	_detail_stats.add_theme_font_size_override("font_size", 12)
	_detail_stats.add_theme_color_override("font_color", Color(0.94, 0.86, 0.62))
	dv.add_child(_detail_stats)

	_detail_bio = Label.new()
	_detail_bio.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_detail_bio.add_theme_font_size_override("font_size", 12)
	_detail_bio.add_theme_color_override("font_color", Color(0.86, 0.82, 0.74))
	dv.add_child(_detail_bio)

	_start_btn = Button.new()
	_start_btn.text = "Hoist Sails — Begin Voyage"
	_start_btn.custom_minimum_size = Vector2(260, 56)
	_style_btn(_start_btn, true)
	_start_btn.pressed.connect(func():
		var cap: Dictionary = world_data.captains[clampi(selected_idx, 0, world_data.captains.size() - 1)]
		new_voyage_requested.emit(String(cap["id"]))
	)
	foot_hb.add_child(_start_btn)

	_select_captain(0)

func _refresh_continue_button() -> void:
	_latest_save_slot = ""
	var best_ts := ""
	var best_meta: Dictionary = {}
	for sname in ["autosave", "slot_1", "slot_2", "slot_3"]:
		var m := SaveManager.get_slot_summary(sname)
		if bool(m.get("exists", false)):
			var ts: String = String(m.get("saved_at", ""))
			if _latest_save_slot.is_empty() or ts >= best_ts:
				_latest_save_slot = sname
				best_ts = ts
				best_meta = m
	if _latest_save_slot.is_empty():
		_continue_btn.visible = false
	else:
		_continue_btn.visible = true
		_continue_btn.text = "Continue Voyage\n%s · Day %d · %ds · %s" % [
			String(best_meta.get("captain_name", "Captain")),
			int(best_meta.get("day", 1)),
			int(best_meta.get("silver", 0)),
			String(best_meta.get("location", "At Sea"))
		]

func _select_captain(idx: int) -> void:
	if world_data.captains.is_empty():
		return
	selected_idx = clampi(idx, 0, world_data.captains.size() - 1)
	for i in range(_card_buttons.size()):
		_style_card(_card_buttons[i], i == selected_idx)

	var c: Dictionary = world_data.captains[selected_idx]
	var home_id := String(c.get("home_port", "porto_novo"))
	var home_tex := _load_art("res://assets/art/ports/port_%s.png" % home_id)
	if home_tex != null and _bg_rect != null:
		_bg_rect.texture = home_tex
	_detail_portrait.texture = _load_art("res://assets/art/portraits/%s.png" % String(c.get("portrait_id", "char_lorenzo_merchant")))
	_detail_name.text = "%s  —  %s" % [String(c["name"]), String(c["title"])]
	var hp := world_data.get_port_by_id(String(c.get("home_port", "porto_novo")))
	var ship_nm := _ship_name_by_id(String(c.get("start_ship_id", "trade_brigantine")))
	_detail_title.text = "Home Port: %s (%s)   ·   Flagship: %s   ·   Treasury: %d silver" % [
		String(hp.get("name", "Porto Novo")), String(hp.get("region", "")), ship_nm, int(c.get("start_silver", 700))
	]
	_detail_stats.text = "Modifiers:  Sell +%d%% · Lookout %.0f%% · Discovery %.0f%% · Combat %.0f%%" % [
		int(round(float(c.get("sell_bonus", 0.0)) * 100.0)),
		float(c.get("lookout_mult", 1.0)) * 100.0,
		float(c.get("discovery_mult", 1.0)) * 100.0,
		float(c.get("combat_mult", 1.0)) * 100.0,
	]
	_detail_bio.text = String(c.get("bio", ""))

func _ship_name_by_id(sid: String) -> String:
	for s in world_data.ships:
		if String(s["id"]) == sid:
			return String(s["name"])
	return "Trade Brigantine"

func _load_art(path: String) -> Texture2D:
	if _art_cache.has(path):
		return _art_cache[path]
	if ResourceLoader.exists(path):
		var t := load(path) as Texture2D
		_art_cache[path] = t
		return t
	return null

func _style_card(btn: Button, selected: bool) -> void:
	var n := StyleBoxFlat.new()
	n.bg_color = Color(0.18, 0.14, 0.09, 0.96) if selected else Color(0.10, 0.09, 0.078, 0.90)
	n.border_color = Color(0.99, 0.83, 0.38, 1.0) if selected else Color(0.54, 0.45, 0.28, 0.78)
	n.set_border_width_all(2 if selected else 1)
	n.set_corner_radius_all(6)
	var h := n.duplicate()
	h.bg_color = n.bg_color.lightened(0.08)
	h.border_color = Color(0.95, 0.80, 0.44, 0.95)
	btn.add_theme_stylebox_override("normal", n)
	btn.add_theme_stylebox_override("hover", h)
	btn.add_theme_stylebox_override("pressed", n)

func _style_btn(btn: Button, primary: bool) -> void:
	var n := StyleBoxFlat.new()
	n.bg_color = Color(0.30, 0.22, 0.11, 0.97) if primary else Color(0.16, 0.14, 0.11, 0.92)
	n.border_color = Color(0.96, 0.80, 0.40, 0.98) if primary else Color(0.60, 0.48, 0.28, 0.85)
	n.set_border_width_all(2 if primary else 1)
	n.set_corner_radius_all(5)
	n.content_margin_left = 12
	n.content_margin_right = 12
	n.content_margin_top = 8
	n.content_margin_bottom = 8
	var h := n.duplicate()
	h.bg_color = n.bg_color.lightened(0.15)
	btn.add_theme_stylebox_override("normal", n)
	btn.add_theme_stylebox_override("hover", h)
	btn.add_theme_stylebox_override("pressed", n)
	btn.add_theme_color_override("font_color", Color(0.99, 0.95, 0.84))
