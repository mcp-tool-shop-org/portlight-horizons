class_name HarbourDesk
extends Control

signal close_requested()
signal walk_town_requested(port: Dictionary)
signal save_slot_requested(slot_name: String)
signal load_slot_requested(slot_name: String)
signal return_to_title_requested()
signal sfx_coin_requested()
signal sfx_contract_requested()
signal toast_requested(msg: String)
signal ship_upgraded()

var world_data: WorldMapData
var economy: EconomyManager
var ship: ShipController
var active_port: Dictionary = {}
var current_day: int = 1
var active_tab: String = "market" # market | guild | shipyard | tavern | saves
var sea_menu_mode: bool = false
var _last_rumor: String = ""
var _rumor_salt: int = 0

var _panel: PanelContainer
var _banner_bg: TextureRect
var _npc_portrait: TextureRect
var _npc_quote_lbl: Label
var _region_lbl: Label
var _title_lbl: Label
var _desc_lbl: Label
var _status_lbl: Label
var _tab_row: HBoxContainer
var _tab_buttons: Dictionary = {}
var _body_scroll: ScrollContainer
var _body_vbox: VBoxContainer
var _walk_btn: Button
var _sail_btn: Button
var _art_cache: Dictionary = {}
var _last_header_tab_key: String = ""
var _market_cache_port: String = ""
var _market_cache_goods: Array[String] = []
var _market_row_widgets: Dictionary = {}
var _btn_styles_primary: Array[StyleBoxFlat] = []
var _btn_styles_secondary: Array[StyleBoxFlat] = []

func setup(p_world: WorldMapData, p_econ: EconomyManager, p_ship: ShipController) -> void:
	world_data = p_world
	economy = p_econ
	ship = p_ship
	set_anchors_preset(Control.PRESET_FULL_RECT)
	visible = false
	mouse_filter = Control.MOUSE_FILTER_STOP

	var dim := ColorRect.new()
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	dim.color = Color(0.03, 0.04, 0.06, 0.62)
	add_child(dim)

	_panel = PanelContainer.new()
	_panel.anchor_left = 0.5
	_panel.anchor_top = 0.5
	_panel.anchor_right = 0.5
	_panel.anchor_bottom = 0.5
	_panel.offset_left = -505.0
	_panel.offset_top = -318.0
	_panel.offset_right = 505.0
	_panel.offset_bottom = 318.0
	_apply_panel_style(_panel, Color(0.78, 0.63, 0.34, 0.96))
	add_child(_panel)

	var root_v := VBoxContainer.new()
	root_v.add_theme_constant_override("separation", 8)
	_panel.add_child(root_v)

	# Illustrated Painted Interior Banner + Gold-Framed NPC Portrait Header!
	var banner_frame := PanelContainer.new()
	banner_frame.custom_minimum_size = Vector2(0, 118)
	var bstyle := StyleBoxFlat.new()
	bstyle.bg_color = Color(0.08, 0.07, 0.06, 1.0)
	bstyle.border_color = Color(0.76, 0.61, 0.34, 0.90)
	bstyle.set_border_width_all(1)
	bstyle.set_corner_radius_all(5)
	bstyle.set_content_margin_all(0)
	banner_frame.add_theme_stylebox_override("panel", bstyle)
	banner_frame.clip_children = CanvasItem.CLIP_CHILDREN_AND_DRAW
	root_v.add_child(banner_frame)

	var banner_ctrl := Control.new()
	banner_ctrl.custom_minimum_size = Vector2(0, 116)
	banner_ctrl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	banner_frame.add_child(banner_ctrl)

	_banner_bg = TextureRect.new()
	_banner_bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	_banner_bg.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_banner_bg.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	_banner_bg.modulate = Color(0.78, 0.74, 0.68, 1.0)
	banner_ctrl.add_child(_banner_bg)

	var banner_scrim := ColorRect.new()
	banner_scrim.set_anchors_preset(Control.PRESET_FULL_RECT)
	banner_scrim.color = Color(0.05, 0.045, 0.038, 0.62)
	banner_ctrl.add_child(banner_scrim)

	var banner_pad := MarginContainer.new()
	banner_pad.set_anchors_preset(Control.PRESET_FULL_RECT)
	banner_pad.add_theme_constant_override("margin_left", 10)
	banner_pad.add_theme_constant_override("margin_right", 12)
	banner_pad.add_theme_constant_override("margin_top", 8)
	banner_pad.add_theme_constant_override("margin_bottom", 8)
	banner_ctrl.add_child(banner_pad)

	var head_row := HBoxContainer.new()
	head_row.add_theme_constant_override("separation", 14)
	banner_pad.add_child(head_row)

	var port_frame := PanelContainer.new()
	port_frame.custom_minimum_size = Vector2(100, 100)
	var pstyle := StyleBoxFlat.new()
	pstyle.bg_color = Color(0.10, 0.09, 0.08, 1.0)
	pstyle.border_color = Color(0.90, 0.74, 0.38, 0.96)
	pstyle.set_border_width_all(2)
	pstyle.set_corner_radius_all(4)
	pstyle.set_content_margin_all(2)
	port_frame.add_theme_stylebox_override("panel", pstyle)
	head_row.add_child(port_frame)

	_npc_portrait = TextureRect.new()
	_npc_portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_npc_portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	_npc_portrait.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_npc_portrait.size_flags_vertical = Control.SIZE_EXPAND_FILL
	port_frame.add_child(_npc_portrait)

	var head_left := VBoxContainer.new()
	head_left.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	head_left.add_theme_constant_override("separation", 2)
	head_row.add_child(head_left)

	_region_lbl = Label.new()
	_region_lbl.add_theme_font_size_override("font_size", 11)
	_region_lbl.add_theme_color_override("font_color", Color(0.94, 0.78, 0.44))
	head_left.add_child(_region_lbl)

	_title_lbl = Label.new()
	_title_lbl.add_theme_font_size_override("font_size", 22)
	_title_lbl.add_theme_color_override("font_color", Color(0.99, 0.95, 0.86))
	head_left.add_child(_title_lbl)

	_npc_quote_lbl = Label.new()
	_npc_quote_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_npc_quote_lbl.add_theme_font_size_override("font_size", 12)
	_npc_quote_lbl.add_theme_color_override("font_color", Color(0.96, 0.90, 0.72))
	head_left.add_child(_npc_quote_lbl)

	_desc_lbl = Label.new()
	_desc_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_desc_lbl.add_theme_font_size_override("font_size", 11)
	_desc_lbl.add_theme_color_override("font_color", Color(0.84, 0.81, 0.74))
	head_left.add_child(_desc_lbl)

	_status_lbl = Label.new()
	_status_lbl.add_theme_font_size_override("font_size", 13)
	_status_lbl.add_theme_color_override("font_color", Color(0.62, 0.88, 0.80))
	root_v.add_child(_status_lbl)

	# Navigation Tabs
	_tab_row = HBoxContainer.new()
	_tab_row.add_theme_constant_override("separation", 6)
	root_v.add_child(_tab_row)

	var tabs := [
		["market", "Market Exchange"],
		["guild", "Guild & Discoveries"],
		["shipyard", "Shipyard & Refit"],
		["tavern", "Harbour Tavern"],
		["saves", "Voyage Log & Saves"],
	]
	for t in tabs:
		var tid: String = String(t[0])
		var btn := Button.new()
		btn.text = String(t[1])
		btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		btn.pressed.connect(func():
			active_tab = tid
			refresh()
		)
		_tab_row.add_child(btn)
		_tab_buttons[tid] = btn

	root_v.add_child(HSeparator.new())

	# Scrollable tab body
	_body_scroll = ScrollContainer.new()
	_body_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	_body_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	root_v.add_child(_body_scroll)

	_body_vbox = VBoxContainer.new()
	_body_vbox.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_body_vbox.add_theme_constant_override("separation", 7)
	_body_scroll.add_child(_body_vbox)

	root_v.add_child(HSeparator.new())

	# Bottom action bar
	var foot := HBoxContainer.new()
	foot.add_theme_constant_override("separation", 10)
	root_v.add_child(foot)

	_walk_btn = Button.new()
	_walk_btn.text = "Back to Harbour Quay [Esc]"
	_walk_btn.custom_minimum_size = Vector2(240, 38)
	_style_btn(_walk_btn, false)
	_walk_btn.pressed.connect(func():
		if not active_port.is_empty():
			walk_town_requested.emit(active_port)
	)
	foot.add_child(_walk_btn)

	var fsp := Control.new()
	fsp.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	foot.add_child(fsp)

	_sail_btn = Button.new()
	_sail_btn.text = "Weigh Anchor & Set Sail"
	_sail_btn.custom_minimum_size = Vector2(260, 38)
	_style_btn(_sail_btn, true)
	_sail_btn.pressed.connect(func(): close_requested.emit())
	foot.add_child(_sail_btn)

func open_port(port: Dictionary, day_num: int, initial_tab: String = "market") -> void:
	sea_menu_mode = false
	active_port = port
	current_day = day_num
	active_tab = initial_tab
	_rumor_salt = day_num
	_last_rumor = _compose_tavern_rumor()
	_tab_row.visible = true
	_walk_btn.visible = true
	_sail_btn.text = "Weigh Anchor & Set Sail [E / Esc]"
	visible = true
	refresh()

func open_sea_save_menu(day_num: int) -> void:
	sea_menu_mode = true
	active_port = {}
	current_day = day_num
	active_tab = "saves"
	_tab_row.visible = false
	_walk_btn.visible = false
	_sail_btn.text = "Resume Voyage [Esc]"
	visible = true
	refresh()

func close_desk() -> void:
	visible = false

func _compose_tavern_rumor() -> String:
	# Live best-margin / wonder hint rumor + a canon regional tavern rumor.
	var live := economy.build_live_tavern_rumor(active_port)
	var canon := CanonFlavor.regional_rumor(String(active_port.get("region", "")), _rumor_salt)
	if canon.is_empty():
		return live
	if live.is_empty():
		return canon
	return live + "\n" + canon

func _load_art(path: String) -> Texture2D:
	if _art_cache.has(path):
		return _art_cache[path]
	if ResourceLoader.exists(path):
		var t := load(path) as Texture2D
		_art_cache[path] = t
		return t
	return null

func _update_illustrated_header() -> void:
	var bg_map := {
		"market": "res://assets/art/interiors/market.png",
		"guild": "res://assets/art/interiors/guild.png",
		"shipyard": "res://assets/art/interiors/shipyard.png",
		"tavern": "res://assets/art/interiors/tavern.png",
		"saves": "res://assets/art/interiors/saves.png",
	}
	var npc_map := {
		"market": ["res://assets/art/portraits/npc_market.png", "Market Factor: \"Scales are balanced and casks are tallied, Captain. What's in the hold?\""],
		"guild": ["res://assets/art/portraits/npc_guild.png", "Guild Registrar: \"Sign a charter or report uncharted wonders for Guild patronage.\""],
		"shipyard": ["res://assets/art/portraits/npc_shipwright.png", "Master Shipwright: \"Oak timbers, canvas, or broadside ports — name your refit, Captain.\""],
		"tavern": ["res://assets/art/portraits/npc_tavern.png", "Tavern Host: \"Step inside out of the spray! Buy a round and hear the latest lanes.\""],
		"saves": ["res://assets/art/portraits/npc_harbour_master.png", "Harbour Master: \"Every voyage deserves a clean logbook before the tide turns.\""],
	}
	var tab_key := "saves" if sea_menu_mode else active_tab
	if tab_key == _last_header_tab_key:
		return
	_last_header_tab_key = tab_key
	_banner_bg.texture = _load_art(String(bg_map.get(tab_key, bg_map["market"])))
	var np: Array = npc_map.get(tab_key, npc_map["market"])
	_npc_portrait.texture = _load_art(String(np[0]))
	_npc_quote_lbl.text = String(np[1])

func refresh() -> void:
	if not visible:
		return
	_update_illustrated_header()
	var cap_tons := economy.get_effective_cargo_cap(ship.get_current_ship())
	var used_tons := economy.get_cargo_used_tons()
	var guns := economy.get_effective_cannons(ship.get_current_ship())
	var capt := economy.get_captain()

	if sea_menu_mode:
		_region_lbl.text = "VOYAGE LOG & SAVE SLOTS  ·  %s (%s)" % [String(capt.get("name", "")).to_upper(), economy.get_rank_title().to_upper()]
		_title_lbl.text = "Captain's Cabin — Save & Load"
		_desc_lbl.text = "Save your expedition at any time. Entering any harbour also updates the Dock Autosave automatically."
	else:
		var feats: Array = active_port.get("features", [])
		var feat_str := ("  ·  " + ", ".join(feats).to_upper().replace("_", " ")) if not feats.is_empty() else ""
		_region_lbl.text = "%s  ·  HARBOUR SANCTUARY%s" % [String(active_port.get("region", "")).to_upper(), feat_str]
		_title_lbl.text = String(active_port.get("name", "Port"))
		_desc_lbl.text = String(active_port.get("description", ""))

	_status_lbl.text = "Silver: %ds  ·  Cargo: %.1f/%.0f t  ·  Hull: %d/%d  ·  Water: %dd  ·  Food: %dd  ·  Crew: %d/%d  ·  Guns: %d  ·  Morale: %d%%" % [
		ship.silver, used_tons, cap_tons,
		int(round(ship.hull_hp)), int(round(ship.hull_max)),
		int(ceil(ship.water_days)), int(ceil(ship.food_days)),
		ship.crew, ship.crew_max, guns, int(round(ship.morale))
	]

	for tid in _tab_buttons.keys():
		var b: Button = _tab_buttons[tid]
		_style_btn(b, String(tid) == active_tab)

	if active_tab == "market" and not sea_menu_mode and _try_update_market_tab_in_place():
		return

	_clear_market_cache()
	for ch in _body_vbox.get_children():
		ch.queue_free()

	match active_tab:
		"market": _build_market_tab()
		"guild": _build_guild_tab()
		"shipyard": _build_shipyard_tab()
		"tavern": _build_tavern_tab()
		"saves": _build_saves_tab()

func _clear_market_cache() -> void:
	_market_cache_port = ""
	_market_cache_goods.clear()
	_market_row_widgets.clear()

func _collect_market_good_ids(pmap: Dictionary) -> Array[String]:
	var good_ids: Array[String] = []
	for g in world_data.goods:
		var gid: String = String(g["id"])
		if pmap.has(gid) or economy.get_cargo_qty(gid) > 0:
			good_ids.append(gid)
	return good_ids

func _try_update_market_tab_in_place() -> bool:
	if active_port.is_empty() or _market_row_widgets.is_empty():
		return false
	var pid: String = String(active_port["id"])
	if pid != _market_cache_port:
		return false
	var pmap: Dictionary = economy.markets.get(pid, {})
	var good_ids := _collect_market_good_ids(pmap)
	if good_ids != _market_cache_goods:
		return false
	var free_tons := maxf(0.0, economy.get_effective_cargo_cap(ship.get_current_ship()) - economy.get_cargo_used_tons())
	for gid in good_ids:
		var wrec: Dictionary = _market_row_widgets.get(gid, {})
		if wrec.is_empty():
			return false
		_sync_market_row_widgets(pid, gid, pmap, free_tons, wrec)
	return true

func _sync_market_row_widgets(pid: String, gid: String, pmap: Dictionary, free_tons: float, wrec: Dictionary) -> void:
	var g: Dictionary = economy.goods_by_id[gid]
	var in_market := pmap.has(gid)
	var hold_qty := economy.get_cargo_qty(gid)
	var avg_cost := economy.get_cargo_avg_cost(gid)
	var slot: Dictionary = pmap[gid] if in_market else economy._get_or_virtual_slot(pid, gid)

	var stock := int(slot["stock_current"]) if in_market else 0
	var buy_p := int(slot["buy_price"]) if in_market else 0
	var sell_p := int(slot["sell_price"])
	var w: float = float(g["weight_per_unit"])

	var stock_lbl: Label = wrec["stock_lbl"]
	var buy_lbl: Label = wrec["buy_lbl"]
	var sell_lbl: Label = wrec["sell_lbl"]
	var hold_lbl: Label = wrec["hold_lbl"]

	stock_lbl.text = str(stock) if in_market else "—"
	buy_lbl.text = ("%ds" % buy_p) if in_market else "—"
	var sell_col := Color(0.52, 0.92, 0.62) if (hold_qty > 0 and sell_p > avg_cost) else Color(0.88, 0.84, 0.74)
	sell_lbl.text = "%ds" % sell_p
	sell_lbl.add_theme_color_override("font_color", sell_col)
	hold_lbl.text = ("%d (%ds)" % [hold_qty, avg_cost]) if hold_qty > 0 else "0"
	hold_lbl.add_theme_color_override("font_color", Color(0.72, 0.90, 0.94) if hold_qty > 0 else Color(0.55, 0.54, 0.50))

	var max_fit := int(floor(free_tons / maxf(w, 0.1)))
	var max_buy := mini(stock, max_fit)
	if in_market and buy_p > 0:
		var affordable := int(ship.silver / maxi(1, buy_p))
		max_buy = mini(max_buy, affordable)
	wrec["max_buy"] = max_buy
	wrec["hold_qty"] = hold_qty

	var buy_btns: Array = wrec["buy_btns"]
	var buy_qtys := [1, 5, max_buy]
	for idx in range(3):
		var qn: int = int(buy_qtys[idx])
		var b: Button = buy_btns[idx]
		var can_buy := in_market and qn > 0 and stock >= qn and max_fit >= qn
		if can_buy:
			var q_check := economy.quote_buy(pid, gid, qn)
			can_buy = bool(q_check["ok"]) and ship.silver >= int(q_check["total"])
		b.disabled = not can_buy

	var sell_btns: Array = wrec["sell_btns"]
	var sell_qtys := [1, 5, hold_qty]
	for idx in range(3):
		var sq: int = int(sell_qtys[idx])
		var sb: Button = sell_btns[idx]
		var want_primary := (idx == 2 and hold_qty > 0)
		if bool(wrec.get("sell_all_primary", false)) != want_primary and idx == 2:
			_style_btn(sb, want_primary)
			wrec["sell_all_primary"] = want_primary
		sb.disabled = (hold_qty <= 0 or sq <= 0 or hold_qty < sq)

func _build_market_tab() -> void:
	if active_port.is_empty():
		return
	var pid: String = String(active_port["id"])
	var pmap: Dictionary = economy.markets.get(pid, {})

	# Quick column header
	var hdr := _make_row_box(Color(0.16, 0.13, 0.09, 0.92))
	_add_col_label(hdr, "Commodity", 155, Color(0.92, 0.80, 0.48), 12)
	_add_col_label(hdr, "Market", 96, Color(0.92, 0.80, 0.48), 12)
	_add_col_label(hdr, "Stock", 52, Color(0.92, 0.80, 0.48), 12)
	_add_col_label(hdr, "Buy", 56, Color(0.92, 0.80, 0.48), 12)
	_add_col_label(hdr, "Sell", 56, Color(0.92, 0.80, 0.48), 12)
	_add_col_label(hdr, "Hold (Avg)", 95, Color(0.92, 0.80, 0.48), 12)
	_add_col_label(hdr, "Trade Actions (Fair Unit Curve)", 360, Color(0.92, 0.80, 0.48), 12)

	# Show all goods stocked here + any foreign goods currently carried in hold
	var good_ids := _collect_market_good_ids(pmap)
	var free_tons := maxf(0.0, economy.get_effective_cargo_cap(ship.get_current_ship()) - economy.get_cargo_used_tons())
	_market_cache_port = pid
	_market_cache_goods = good_ids.duplicate()
	_market_row_widgets.clear()

	for gid in good_ids:
		var g: Dictionary = economy.goods_by_id[gid]
		var in_market := pmap.has(gid)
		var slot: Dictionary = pmap[gid] if in_market else economy._get_or_virtual_slot(pid, gid)
		var aff := float(slot.get("local_affinity", 1.0))

		var tag_txt := "STANDARD"
		var tag_col := Color(0.75, 0.74, 0.68)
		if not in_market:
			tag_txt = "FOREIGN"
			tag_col = Color(0.54, 0.84, 0.96)
		elif aff >= 1.25:
			tag_txt = "CHEAP EXPORT"
			tag_col = Color(0.50, 0.88, 0.58)
		elif aff <= 0.70:
			tag_txt = "HIGH DEMAND"
			tag_col = Color(0.98, 0.78, 0.36)

		var row := _make_row_box(Color(0.12, 0.105, 0.088, 0.88))
		var g_name: String = String(g["name"])
		var w: float = float(g["weight_per_unit"])
		var w_tag := (" (%.1ft)" % w) if absf(w - 1.0) > 0.05 else ""
		_add_col_label(row, g_name + w_tag, 155, Color(0.96, 0.92, 0.84), 13)
		_add_col_label(row, tag_txt, 96, tag_col, 11)
		var stock_lbl := _add_col_label(row, "—", 52, Color(0.84, 0.82, 0.76), 12)
		var buy_lbl := _add_col_label(row, "—", 56, Color(0.96, 0.86, 0.62), 12)
		var sell_lbl := _add_col_label(row, "0s", 56, Color(0.88, 0.84, 0.74), 12)
		var hold_lbl := _add_col_label(row, "0", 95, Color(0.55, 0.54, 0.50), 12)

		var actions := HBoxContainer.new()
		actions.add_theme_constant_override("separation", 4)
		row.add_child(actions)

		var wrec := {
			"row": row,
			"stock_lbl": stock_lbl,
			"buy_lbl": buy_lbl,
			"sell_lbl": sell_lbl,
			"hold_lbl": hold_lbl,
			"buy_btns": [],
			"sell_btns": [],
			"max_buy": 0,
			"hold_qty": 0,
			"sell_all_primary": false,
		}

		# Buy 1 / Buy 5 / Buy Max
		for spec_idx in range(3):
			var lbl: String = ["+1", "+5", "Max"][spec_idx]
			var b := Button.new()
			b.text = lbl
			b.custom_minimum_size = Vector2(46, 26)
			_style_btn(b, false)
			var cap_gid := gid
			var cap_idx := spec_idx
			b.pressed.connect(func():
				var cur_pid := String(active_port.get("id", pid))
				var rec: Dictionary = _market_row_widgets.get(cap_gid, {})
				var qty_now := 1 if cap_idx == 0 else (5 if cap_idx == 1 else int(rec.get("max_buy", 0)))
				var res := economy.execute_buy(cur_pid, cap_gid, qty_now, ship, current_day)
				if bool(res["ok"]):
					sfx_coin_requested.emit()
				toast_requested.emit(String(res["msg"]))
				refresh()
			)
			actions.add_child(b)
			wrec["buy_btns"].append(b)

		var sep := VSeparator.new()
		actions.add_child(sep)

		# Sell 1 / Sell 5 / Sell All
		for spec_idx in range(3):
			var slbl: String = ["-1", "-5", "All"][spec_idx]
			var sb := Button.new()
			sb.text = slbl
			sb.custom_minimum_size = Vector2(46, 26)
			_style_btn(sb, false)
			var cap_gid2 := gid
			var cap_sidx := spec_idx
			sb.pressed.connect(func():
				var cur_pid := String(active_port.get("id", pid))
				var rec: Dictionary = _market_row_widgets.get(cap_gid2, {})
				var sq_now := 1 if cap_sidx == 0 else (5 if cap_sidx == 1 else int(rec.get("hold_qty", 0)))
				var res := economy.execute_sell(cur_pid, cap_gid2, sq_now, ship, current_day)
				if bool(res["ok"]):
					sfx_coin_requested.emit()
				toast_requested.emit(String(res["msg"]))
				refresh()
			)
			actions.add_child(sb)
			wrec["sell_btns"].append(sb)

		_market_row_widgets[gid] = wrec
		_sync_market_row_widgets(pid, gid, pmap, free_tons, wrec)

func _build_guild_tab() -> void:
	if active_port.is_empty():
		return
	var pid: String = String(active_port["id"])

	# 1. Discovery Patronage & Three Fame Tracks
	var disc_box := _make_card_box(Color(0.15, 0.13, 0.09, 0.94))

	var disc_head := HBoxContainer.new()
	disc_box.add_child(disc_head)
	var disc_info := VBoxContainer.new()
	disc_info.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	disc_head.add_child(disc_info)

	var unrep := economy.get_unreported_wonders()
	var charted_n := economy.get_discovered_wonders_count()
	var l1 := Label.new()
	l1.text = "Cartography & Fame  ·  %s" % economy.get_rank_title()
	l1.add_theme_font_size_override("font_size", 15)
	l1.add_theme_color_override("font_color", Color(0.98, 0.88, 0.56))
	disc_info.add_child(l1)

	var l2 := Label.new()
	l2.text = "Trade Fame: %d   ·   Discovery Fame: %d   ·   Naval Fame: %d   ·   Wonders Charted: %d / %d (%d unreported)" % [
		economy.trade_fame, economy.discovery_fame, economy.naval_fame,
		charted_n, world_data.discoveries.size(), unrep.size()
	]
	l2.add_theme_font_size_override("font_size", 12)
	l2.add_theme_color_override("font_color", Color(0.84, 0.82, 0.74))
	disc_info.add_child(l2)

	var rep_btn := Button.new()
	var est_sil := 0
	for w in unrep:
		est_sil += int(round(float(int(w["reward_silver"])) * economy.get_discovery_reward_mult()))
	rep_btn.text = ("Report %d Wonder%s (+%ds)" % [unrep.size(), "" if unrep.size() == 1 else "s", est_sil]) if not unrep.is_empty() else "No Unreported Wonders"
	rep_btn.disabled = unrep.is_empty()
	_style_btn(rep_btn, not unrep.is_empty())
	rep_btn.pressed.connect(func():
		var res := economy.report_all_discoveries(ship)
		if bool(res["ok"]):
			sfx_coin_requested.emit()
		toast_requested.emit(String(res["msg"]))
		refresh()
	)
	disc_head.add_child(rep_btn)

	# 2. Active Contracts
	_add_section_header("Your Active Merchant Guild Contracts (%d / 3)" % economy.active_contracts.size())
	if economy.active_contracts.is_empty():
		var emp := Label.new()
		emp.text = "No active delivery contracts. Accept one below to earn guaranteed silver & Trade Fame."
		emp.add_theme_font_size_override("font_size", 12)
		emp.add_theme_color_override("font_color", Color(0.70, 0.68, 0.62))
		_body_vbox.add_child(emp)
	else:
		for c in economy.active_contracts:
			var card := _make_row_box(Color(0.12, 0.14, 0.11, 0.92))
			var days_left := maxi(0, int(c["deadline_day"]) - current_day)
			var have_qty := economy.get_cargo_qty(String(c["good_id"]))
			var need_qty := int(c["qty"])
			var at_dest := String(c["dest_port_id"]) == pid

			var info := VBoxContainer.new()
			info.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			card.add_child(info)
			var t_lbl := Label.new()
			t_lbl.text = "%s  —  Deliver %dx %s to %s (%s)" % [String(c["title"]), need_qty, String(c["good_name"]), String(c["dest_port_name"]), String(c["dest_region"])]
			t_lbl.add_theme_font_size_override("font_size", 13)
			t_lbl.add_theme_color_override("font_color", Color(0.96, 0.92, 0.80))
			info.add_child(t_lbl)
			var s_lbl := Label.new()
			s_lbl.text = "Payout: %d silver (+%d Fame)  ·  In Hold: %d/%d  ·  Deadline: %d days left" % [int(c["reward"]), int(c["fame"]), have_qty, need_qty, days_left]
			s_lbl.add_theme_font_size_override("font_size", 12)
			s_lbl.add_theme_color_override("font_color", Color(0.60, 0.90, 0.68) if (at_dest and have_qty >= need_qty) else Color(0.80, 0.78, 0.70))
			info.add_child(s_lbl)

			var turn_btn := Button.new()
			turn_btn.text = "Deliver & Collect!" if at_dest else "Sail to %s" % String(c["dest_port_name"])
			turn_btn.disabled = not (at_dest and have_qty >= need_qty)
			_style_btn(turn_btn, at_dest and have_qty >= need_qty)
			var uid_cap := int(c["uid"])
			turn_btn.pressed.connect(func():
				var res := economy.turn_in_contract(pid, uid_cap, ship)
				if bool(res["ok"]):
					sfx_coin_requested.emit()
				toast_requested.emit(String(res["msg"]))
				refresh()
			)
			card.add_child(turn_btn)

	# 3b. Charted World Discoveries Almanac
	var charted_list: Array[Dictionary] = []
	for d in world_data.discoveries:
		if bool(d.get("discovered", false)):
			charted_list.append(d)
	if not charted_list.is_empty():
		_add_section_header("Charted World Discoveries Log (%d / %d)" % [charted_list.size(), world_data.discoveries.size()])
		for d in charted_list:
			var wcard := _make_row_box(Color(0.14, 0.125, 0.09, 0.90))
			var winfo := VBoxContainer.new()
			winfo.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			wcard.add_child(winfo)
			var wl1 := Label.new()
			wl1.text = "%s  (%s · %s)%s" % [
				String(d["name"]), String(d["category"]), String(d["region"]),
				"  [REPORTED]" if bool(d.get("reported", false)) else "  [NEW — REPORT ABOVE!]"
			]
			wl1.add_theme_font_size_override("font_size", 13)
			wl1.add_theme_color_override("font_color", Color(0.98, 0.88, 0.52))
			winfo.add_child(wl1)
			var wl2 := Label.new()
			wl2.text = String(d["description"])
			wl2.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			wl2.add_theme_font_size_override("font_size", 11)
			wl2.add_theme_color_override("font_color", Color(0.84, 0.80, 0.72))
			winfo.add_child(wl2)

	# 3. Available Guild Contracts at This Port
	_add_section_header("Available Contracts at %s" % String(active_port["name"]))
	var avail := economy.get_available_contracts(pid, current_day)
	for c in avail:
		var card := _make_row_box(Color(0.12, 0.105, 0.09, 0.90))
		var info := VBoxContainer.new()
		info.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		card.add_child(info)
		var t_lbl := Label.new()
		t_lbl.text = "%s  —  %dx %s -> %s (%s)" % [String(c["title"]), int(c["qty"]), String(c["good_name"]), String(c["dest_port_name"]), String(c["dest_region"])]
		t_lbl.add_theme_font_size_override("font_size", 13)
		t_lbl.add_theme_color_override("font_color", Color(0.95, 0.90, 0.78))
		info.add_child(t_lbl)
		var s_lbl := Label.new()
		s_lbl.text = "Reward: %d silver (+%d Fame)  ·  %d days allowed" % [int(c["reward"]), int(c["fame"]), int(c["days_allowed"])]
		s_lbl.add_theme_font_size_override("font_size", 12)
		s_lbl.add_theme_color_override("font_color", Color(0.82, 0.74, 0.52))
		info.add_child(s_lbl)

		var acc_btn := Button.new()
		acc_btn.text = "Accept Contract"
		acc_btn.disabled = economy.active_contracts.size() >= 3
		_style_btn(acc_btn, false)
		var uid_c := int(c["uid"])
		acc_btn.pressed.connect(func():
			var res := economy.accept_contract(pid, uid_c)
			if bool(res["ok"]):
				sfx_contract_requested.emit()
			toast_requested.emit(String(res["msg"]))
			refresh()
		)
		card.add_child(acc_btn)

func _build_shipyard_tab() -> void:
	if active_port.is_empty():
		return
	var cur_ship := ship.get_current_ship()
	var rep_rate := int(active_port.get("repair_cost", 2))
	var prov_rate := int(active_port.get("provision_cost", 2))
	var crew_rate := int(active_port.get("crew_cost", 5))

	# 1. Core Harbour Maintenance (Supplies, Hull Repair, Crew Hiring)
	var maint_row := HBoxContainer.new()
	maint_row.add_theme_constant_override("separation", 8)
	_body_vbox.add_child(maint_row)

	var sup_need := int(ceil(maxf(0.0, ship.max_supplies_days - ship.food_days) + maxf(0.0, ship.max_supplies_days - ship.water_days)))
	var sup_cost := maxi(15, mini(65, sup_need * prov_rate))
	var sup_btn := Button.new()
	sup_btn.text = "Top Off Food & Water (%ds)" % sup_cost
	sup_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_style_btn(sup_btn, true)
	sup_btn.pressed.connect(func():
		if ship.silver >= sup_cost:
			ship.silver -= sup_cost
			ship.food_days = ship.max_supplies_days
			ship.water_days = ship.max_supplies_days
			ship.morale = minf(100.0, ship.morale + 12.0)
			sfx_coin_requested.emit()
			toast_requested.emit("Water casks & hardtack topped to %.0f days!" % ship.max_supplies_days)
		else:
			ship.food_days = maxf(ship.food_days, 10.0)
			ship.water_days = maxf(ship.water_days, 10.0)
			toast_requested.emit("Harbourmaster granted emergency 10-day rations.")
		refresh()
	)
	maint_row.add_child(sup_btn)

	var dmg := int(ceil(ship.hull_max - ship.hull_hp))
	var rep_cost := maxi(0, dmg * rep_rate)
	var rep_btn := Button.new()
	rep_btn.text = "Hull Sound" if dmg <= 0 else "Repair Hull (%ds)" % rep_cost
	rep_btn.disabled = (dmg <= 0 or ship.silver < rep_cost)
	rep_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_style_btn(rep_btn, dmg > 0)
	rep_btn.pressed.connect(func():
		if dmg > 0 and ship.silver >= rep_cost:
			ship.silver -= rep_cost
			ship.repair_hull_full()
			sfx_coin_requested.emit()
			toast_requested.emit("Shipwrights caulked & patched hull to 100%%!")
			refresh()
	)
	maint_row.add_child(rep_btn)

	var crew_miss := maxi(0, ship.crew_max - ship.crew)
	var hire_cost := crew_miss * crew_rate
	var crew_btn := Button.new()
	crew_btn.text = "Crew Full (%d/%d)" % [ship.crew, ship.crew_max] if crew_miss <= 0 else "Hire +%d Sailors (%ds)" % [crew_miss, hire_cost]
	crew_btn.disabled = (crew_miss <= 0 or ship.silver < hire_cost)
	crew_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_style_btn(crew_btn, false)
	crew_btn.pressed.connect(func():
		if crew_miss > 0 and ship.silver >= hire_cost:
			ship.silver -= hire_cost
			ship.crew = ship.crew_max
			sfx_coin_requested.emit()
			toast_requested.emit("Signed on %d fresh hands!" % crew_miss)
			refresh()
	)
	maint_row.add_child(crew_btn)

	# 2. Classic New Horizons Shipyard Remodeling (Cargo / Cabins / Guns!)
	_add_section_header("Shipyard Remodel — Tune Hull Allocation (25 silver per refit)")
	var ref_box := _make_card_box(Color(0.13, 0.115, 0.095, 0.92))
	var ref_summary := Label.new()
	ref_summary.text = "Current Allocation:  Cargo Hold %.0f tons   ·   Provision Cabins %.0f days   ·   Broadside Guns %d" % [
		economy.get_effective_cargo_cap(cur_ship),
		economy.get_effective_supplies_days(cur_ship),
		economy.get_effective_cannons(cur_ship)
	]
	ref_summary.add_theme_font_size_override("font_size", 13)
	ref_summary.add_theme_color_override("font_color", Color(0.95, 0.88, 0.64))
	ref_box.add_child(ref_summary)

	var ref_row := HBoxContainer.new()
	ref_row.add_theme_constant_override("separation", 8)
	ref_box.add_child(ref_row)

	var refit_specs := [
		["+Cargo Hold (+10t, -2.5d sup)", "cargo", economy.refit_cargo_steps < 4],
		["+Water/Crew Cabins (+5d sup, -6t)", "cabins", economy.refit_cabins_steps < 4],
		["+Broadside Guns (+2 guns, -8t)", "guns", economy.refit_guns_steps < 4],
		["Reset Blueprint (Free)", "reset", true],
	]
	for rs in refit_specs:
		var rb := Button.new()
		rb.text = String(rs[0])
		rb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		_style_btn(rb, false)
		var kind: String = String(rs[1])
		rb.disabled = not bool(rs[2]) or (kind != "reset" and ship.silver < 25)
		rb.pressed.connect(func():
			if kind == "reset":
				if not economy.try_reset_refits(cur_ship):
					toast_requested.emit("Unload cargo first — hold would shrink below current cargo!")
					return
				ship.apply_refits(economy)
				toast_requested.emit("Restored standard shipyard blueprint.")
				refresh()
				return
			if ship.silver < 25:
				return
			# Ensure cargo currently in hold still fits after remodel!
			var old_cargo := economy.refit_cargo_steps
			var old_cab := economy.refit_cabins_steps
			var old_guns := economy.refit_guns_steps
			match kind:
				"cargo": economy.refit_cargo_steps += 1
				"cabins": economy.refit_cabins_steps += 1
				"guns": economy.refit_guns_steps += 1
			if economy.get_cargo_used_tons() > economy.get_effective_cargo_cap(cur_ship) + 0.001:
				economy.refit_cargo_steps = old_cargo
				economy.refit_cabins_steps = old_cab
				economy.refit_guns_steps = old_guns
				toast_requested.emit("Unload cargo first — hold would shrink below current cargo!")
				return
			ship.silver -= 25
			ship.apply_refits(economy)
			sfx_coin_requested.emit()
			toast_requested.emit("Shipwrights completed hull remodel!")
			refresh()
		)
		ref_row.add_child(rb)

	# 3. Buy / Trade-In Vessels
	_add_section_header("Purchase & Trade-In Vessels (65% trade-in credit on current hull)")
	var trade_in := int(round(float(int(cur_ship.get("price", 800))) * 0.65))
	for idx in range(world_data.ships.size()):
		var s: Dictionary = world_data.ships[idx]
		var is_cur := (idx == ship.current_ship_idx)
		var price := int(s.get("price", 500))
		var net_cost := maxi(0, price - trade_in)

		var scard := _make_row_box(Color(0.16, 0.14, 0.10, 0.94) if is_cur else Color(0.115, 0.10, 0.085, 0.90))
		var sinfo := VBoxContainer.new()
		sinfo.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		scard.add_child(sinfo)

		var sl1 := Label.new()
		sl1.text = "%s%s  —  Speed %d · Cargo %dt · Hull %d · Crew %d · Guns %d · Storm Res %d%%" % [
			String(s["name"]),
			"  [CURRENT FLAGSHIP]" if is_cur else "",
			int(s["speed"]), int(s["cargo_cap"]), int(s["hull_max"]),
			int(s.get("crew_max", 20)), int(s.get("cannons", 4)), int(round(float(s.get("storm_resist", 0.0)) * 100.0))
		]
		sl1.add_theme_font_size_override("font_size", 13)
		sl1.add_theme_color_override("font_color", Color(0.98, 0.88, 0.56) if is_cur else Color(0.94, 0.90, 0.80))
		sinfo.add_child(sl1)

		var sbtn := Button.new()
		if is_cur:
			sbtn.text = "Flagship"
			sbtn.disabled = true
		else:
			sbtn.text = "Buy / Trade-In (%ds)" % net_cost if net_cost > 0 else "Swap (+%ds credit)" % (trade_in - price)
			var fits_cargo := economy.get_cargo_used_tons() <= float(int(s["cargo_cap"])) + 0.001
			sbtn.disabled = (ship.silver < net_cost) or (not fits_cargo)
		_style_btn(sbtn, not is_cur and not sbtn.disabled)
		var cap_idx := idx
		var cap_price := price
		sbtn.pressed.connect(func():
			var net := cap_price - trade_in
			if net > 0 and ship.silver < net:
				toast_requested.emit("Need %d silver after trade-in." % net)
				return
			ship.silver -= net
			economy.reset_refits()
			ship.set_ship_class(cap_idx)
			ship.apply_refits(economy)
			ship.repair_hull_full()
			sfx_coin_requested.emit()
			ship_upgraded.emit()
			toast_requested.emit("Commissioned %s as your new flagship!" % String(world_data.ships[cap_idx]["name"]))
			refresh()
		)
		scard.add_child(sbtn)

func _build_tavern_tab() -> void:
	if active_port.is_empty():
		return
	# 1. Buy a Round & Live Trade/Discovery Rumor
	var rum_box := _make_card_box(Color(0.15, 0.115, 0.085, 0.94))

	var r_head := HBoxContainer.new()
	rum_box.add_child(r_head)
	var r_title := Label.new()
	r_title.text = "The Dockside Tavern — Rumors, Charts & Crew Morale"
	r_title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	r_title.add_theme_font_size_override("font_size", 15)
	r_title.add_theme_color_override("font_color", Color(0.98, 0.86, 0.54))
	r_head.add_child(r_title)

	var round_btn := Button.new()
	round_btn.text = "Buy Sailors a Round (25s · +15% Morale)"
	round_btn.disabled = ship.silver < 25
	_style_btn(round_btn, ship.silver >= 25)
	round_btn.pressed.connect(func():
		if ship.silver >= 25:
			ship.silver -= 25
			ship.morale = minf(100.0, ship.morale + 15.0)
			_rumor_salt += 1
			_last_rumor = _compose_tavern_rumor()
			sfx_coin_requested.emit()
			toast_requested.emit("Crew cheers! Morale lifted & tavern whispers gathered.")
			refresh()
	)
	r_head.add_child(round_btn)

	var rum_lbl := Label.new()
	rum_lbl.text = _last_rumor
	rum_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	rum_lbl.add_theme_font_size_override("font_size", 13)
	rum_lbl.add_theme_color_override("font_color", Color(0.92, 0.88, 0.78))
	rum_box.add_child(rum_lbl)

	# 2. Recruited Officers Aboard
	_add_section_header("Your Officer Roster (%d / 3 Specialist Mates)" % economy.recruited_mates.size())
	if economy.recruited_mates.is_empty():
		var e_lbl := Label.new()
		e_lbl.text = "No specialist mates signed aboard yet. Recruit seasoned officers below for permanent speed, profit, combat & navigation perks."
		e_lbl.add_theme_font_size_override("font_size", 12)
		e_lbl.add_theme_color_override("font_color", Color(0.70, 0.68, 0.60))
		_body_vbox.add_child(e_lbl)
	else:
		for mid in economy.recruited_mates:
			var m := economy.get_mate_by_id(mid)
			var card := _make_row_box(Color(0.11, 0.145, 0.125, 0.92))
			var ml := Label.new()
			ml.text = "%s (%s)  ·  %s  [Wage: %ds/day]" % [String(m["name"]), String(m["role"]), String(m["bio"]), int(m["daily_wage"])]
			ml.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			ml.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			ml.add_theme_font_size_override("font_size", 12)
			ml.add_theme_color_override("font_color", Color(0.74, 0.95, 0.82))
			card.add_child(ml)

			var dis_btn := Button.new()
			dis_btn.text = "Pay Off"
			dis_btn.custom_minimum_size = Vector2(84, 28)
			_style_btn(dis_btn, false)
			var cap_dismiss := String(mid)
			dis_btn.pressed.connect(func():
				var res := economy.dismiss_mate(cap_dismiss)
				toast_requested.emit(String(res["msg"]))
				refresh()
			)
			card.add_child(dis_btn)

	# 3. Officers Looking for a Berth in This Region
	_add_section_header("Specialist Mates Drinking at %s" % String(active_port["name"]))
	var avail_mates := economy.get_tavern_mates_for_port(active_port)
	if avail_mates.is_empty():
		var n_lbl := Label.new()
		n_lbl.text = "No unrecruited specialist officers in port today — check taverns in other seas!"
		n_lbl.add_theme_font_size_override("font_size", 12)
		n_lbl.add_theme_color_override("font_color", Color(0.70, 0.68, 0.62))
		_body_vbox.add_child(n_lbl)
	else:
		for m in avail_mates:
			var card := _make_row_box(Color(0.125, 0.105, 0.09, 0.90))
			var pid_art := "res://assets/art/portraits/%s.png" % String(m.get("portrait_id", "comp_old_henry"))
			var mtex := _load_art(pid_art)
			if mtex != null:
				var pf := PanelContainer.new()
				pf.custom_minimum_size = Vector2(54, 54)
				var pst := StyleBoxFlat.new()
				pst.border_color = Color(0.84, 0.68, 0.36, 0.90)
				pst.set_border_width_all(1)
				pst.set_content_margin_all(1)
				pf.add_theme_stylebox_override("panel", pst)
				var tr := TextureRect.new()
				tr.texture = mtex
				tr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
				tr.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
				tr.size_flags_horizontal = Control.SIZE_EXPAND_FILL
				tr.size_flags_vertical = Control.SIZE_EXPAND_FILL
				pf.add_child(tr)
				card.add_child(pf)
			var info := VBoxContainer.new()
			info.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			card.add_child(info)
			var l1 := Label.new()
			l1.text = "%s  —  %s  (Sign: %ds · Wage: %ds/day)" % [String(m["name"]), String(m["role"]), int(m["hire_cost"]), int(m["daily_wage"])]
			l1.add_theme_font_size_override("font_size", 13)
			l1.add_theme_color_override("font_color", Color(0.96, 0.90, 0.76))
			info.add_child(l1)
			var l2 := Label.new()
			l2.text = String(m["bio"])
			l2.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			l2.add_theme_font_size_override("font_size", 12)
			l2.add_theme_color_override("font_color", Color(0.80, 0.78, 0.70))
			info.add_child(l2)

			var hbtn := Button.new()
			hbtn.text = "Recruit (%ds)" % int(m["hire_cost"])
			hbtn.disabled = (economy.recruited_mates.size() >= 3 or ship.silver < int(m["hire_cost"]))
			_style_btn(hbtn, not hbtn.disabled)
			var cap_mid := String(m["id"])
			hbtn.pressed.connect(func():
				var res := economy.recruit_mate(cap_mid, ship)
				if bool(res["ok"]):
					sfx_coin_requested.emit()
				toast_requested.emit(String(res["msg"]))
				refresh()
			)
			card.add_child(hbtn)

func _build_saves_tab() -> void:
	_add_section_header("Expedition Save Ledger (3 Manual Slots + Automatic Harbour Autosave)")
	var slot_defs := [
		["autosave", "Dock Autosave (Updated on Harbour Entry)", false],
		["slot_1", "Voyage Slot 1", true],
		["slot_2", "Voyage Slot 2", true],
		["slot_3", "Voyage Slot 3", true],
	]
	for sd in slot_defs:
		var sname: String = String(sd[0])
		var stitle: String = String(sd[1])
		var allow_save: bool = bool(sd[2])
		var meta := SaveManager.get_slot_summary(sname)

		var row := _make_row_box(Color(0.12, 0.11, 0.095, 0.92))
		var info := VBoxContainer.new()
		info.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_child(info)

		var l1 := Label.new()
		l1.text = stitle
		l1.add_theme_font_size_override("font_size", 14)
		l1.add_theme_color_override("font_color", Color(0.96, 0.90, 0.74))
		info.add_child(l1)

		var l2 := Label.new()
		if bool(meta.get("exists", false)):
			l2.text = "%s · %s · Day %d · %ds · %s · Ports %d · Wonders %d  (%s)" % [
				String(meta["captain_name"]), String(meta["ship_name"]),
				int(meta["day"]), int(meta["silver"]), String(meta["location"]),
				int(meta["ports"]), int(meta["wonders"]), String(meta["saved_at"])
			]
			l2.add_theme_color_override("font_color", Color(0.72, 0.88, 0.82))
		else:
			l2.text = "Empty Ledger Slot"
			l2.add_theme_color_override("font_color", Color(0.56, 0.54, 0.50))
		l2.add_theme_font_size_override("font_size", 12)
		info.add_child(l2)

		var btns := HBoxContainer.new()
		btns.add_theme_constant_override("separation", 6)
		row.add_child(btns)

		if allow_save:
			var sbtn := Button.new()
			sbtn.text = "Save"
			sbtn.custom_minimum_size = Vector2(76, 32)
			_style_btn(sbtn, true)
			var cap_s := sname
			sbtn.pressed.connect(func():
				save_slot_requested.emit(cap_s)
				refresh()
			)
			btns.add_child(sbtn)

		var lbtn := Button.new()
		lbtn.text = "Load"
		lbtn.custom_minimum_size = Vector2(76, 32)
		lbtn.disabled = not bool(meta.get("exists", false))
		_style_btn(lbtn, false)
		var cap_l := sname
		lbtn.pressed.connect(func(): load_slot_requested.emit(cap_l))
		btns.add_child(lbtn)

	# Switch Captain / Return to Title Screen
	var title_row := _make_row_box(Color(0.14, 0.115, 0.085, 0.92))
	var t_lbl := Label.new()
	t_lbl.text = "Start a New Expedition — Choose from all 6 Playable Captains & Home Ports"
	t_lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	t_lbl.add_theme_font_size_override("font_size", 13)
	t_lbl.add_theme_color_override("font_color", Color(0.92, 0.86, 0.72))
	title_row.add_child(t_lbl)
	var t_btn := Button.new()
	t_btn.text = "6-Captain Selection"
	t_btn.custom_minimum_size = Vector2(180, 34)
	_style_btn(t_btn, false)
	t_btn.pressed.connect(func(): return_to_title_requested.emit())
	title_row.add_child(t_btn)

# --- UI Helpers ---
func _add_section_header(txt: String) -> void:
	var lbl := Label.new()
	lbl.text = txt
	lbl.add_theme_font_size_override("font_size", 14)
	lbl.add_theme_color_override("font_color", Color(0.90, 0.76, 0.44))
	_body_vbox.add_child(lbl)

func _make_row_box(bg: Color) -> HBoxContainer:
	var pc := PanelContainer.new()
	var st := StyleBoxFlat.new()
	st.bg_color = bg
	st.border_color = Color(0.45, 0.37, 0.24, 0.55)
	st.set_border_width_all(1)
	st.set_corner_radius_all(4)
	st.content_margin_left = 10
	st.content_margin_right = 10
	st.content_margin_top = 6
	st.content_margin_bottom = 6
	pc.add_theme_stylebox_override("panel", st)
	_body_vbox.add_child(pc)
	var hb := HBoxContainer.new()
	hb.add_theme_constant_override("separation", 8)
	pc.add_child(hb)
	# Return hb — caller adds children to hb; note pc is already added!
	return hb

func _make_card_box(bg: Color) -> VBoxContainer:
	var pc := PanelContainer.new()
	var st := StyleBoxFlat.new()
	st.bg_color = bg
	st.border_color = Color(0.64, 0.52, 0.30, 0.72)
	st.set_border_width_all(1)
	st.set_corner_radius_all(5)
	st.content_margin_left = 12
	st.content_margin_right = 12
	st.content_margin_top = 8
	st.content_margin_bottom = 8
	pc.add_theme_stylebox_override("panel", st)
	_body_vbox.add_child(pc)
	var vb := VBoxContainer.new()
	vb.add_theme_constant_override("separation", 6)
	pc.add_child(vb)
	return vb

func _add_col_label(parent: Node, txt: String, width: float, col: Color, fsize: int) -> Label:
	var l := Label.new()
	l.text = txt
	l.custom_minimum_size = Vector2(width, 0)
	l.add_theme_font_size_override("font_size", fsize)
	l.add_theme_color_override("font_color", col)
	parent.add_child(l)
	return l

func _apply_panel_style(panel: PanelContainer, border_col: Color) -> void:
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.095, 0.084, 0.070, 0.97)
	style.border_color = border_col
	style.set_border_width_all(2)
	style.set_corner_radius_all(6)
	style.content_margin_left = 20
	style.content_margin_right = 20
	style.content_margin_top = 16
	style.content_margin_bottom = 16
	panel.add_theme_stylebox_override("panel", style)

func _get_btn_styles(primary: bool) -> Array[StyleBoxFlat]:
	var cache := _btn_styles_primary if primary else _btn_styles_secondary
	if cache.is_empty():
		var n := StyleBoxFlat.new()
		n.bg_color = Color(0.28, 0.21, 0.12, 0.96) if primary else Color(0.17, 0.145, 0.11, 0.92)
		n.border_color = Color(0.90, 0.74, 0.40, 0.96) if primary else Color(0.56, 0.46, 0.28, 0.80)
		n.set_border_width_all(1)
		n.set_corner_radius_all(4)
		n.content_margin_left = 8
		n.content_margin_right = 8
		n.content_margin_top = 4
		n.content_margin_bottom = 4
		var h: StyleBoxFlat = n.duplicate()
		h.bg_color = n.bg_color.lightened(0.15)
		var d: StyleBoxFlat = n.duplicate()
		d.bg_color = Color(0.11, 0.10, 0.09, 0.65)
		d.border_color = Color(0.32, 0.28, 0.22, 0.50)
		cache.assign([n, h, d])
	return cache

func _style_btn(btn: Button, primary: bool) -> void:
	var styles := _get_btn_styles(primary)
	btn.add_theme_stylebox_override("normal", styles[0])
	btn.add_theme_stylebox_override("hover", styles[1])
	btn.add_theme_stylebox_override("pressed", styles[0])
	btn.add_theme_stylebox_override("disabled", styles[2])
	btn.add_theme_color_override("font_color", Color(0.98, 0.93, 0.82))
	btn.add_theme_color_override("font_disabled_color", Color(0.48, 0.46, 0.42))
