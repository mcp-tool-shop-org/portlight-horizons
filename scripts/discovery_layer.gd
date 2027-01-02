class_name DiscoveryLayer
extends Node2D

# Renders subtle oceanic glints for nearby uncharted World Discoveries,
# golden charted marvel beacons, and the interactive [Q] Spyglass bearing sweep!

var world_data: WorldMapData
var _t: float = 0.0
var _ship_pos: Vector2 = Vector2.ZERO
var _spyglass_timer: float = 0.0
var _spyglass_origin: Vector2 = Vector2.ZERO
var _spyglass_bearing: float = 0.0
var _spyglass_has_hint: bool = false
var _view_rect: Rect2 = Rect2()
var _had_visible_draw: bool = false

func setup(p_world: WorldMapData) -> void:
	world_data = p_world

func trigger_spyglass_fx(origin: Vector2, has_hint: bool, bearing: float) -> void:
	_spyglass_origin = origin
	_spyglass_has_hint = has_hint
	_spyglass_bearing = bearing
	_spyglass_timer = 2.8

func update_layer(dt: float, ship_pos: Vector2, view_rect: Rect2 = Rect2()) -> void:
	_t += dt
	_ship_pos = ship_pos
	_view_rect = view_rect
	if _spyglass_timer > 0.0:
		_spyglass_timer = maxf(0.0, _spyglass_timer - dt)
	var has_content := _spyglass_timer > 0.0
	if not has_content and world_data != null:
		var use_cull := _view_rect.has_area()
		for d in world_data.discoveries:
			var wp: Vector2 = d["world_pos"]
			var d2 := _ship_pos.distance_squared_to(wp)
			var is_disc := bool(d.get("discovered", false))
			var max_d2 := (2200.0 * 2200.0) if is_disc else (1100.0 * 1100.0)
			if d2 <= max_d2 and ((not use_cull) or _view_rect.has_point(wp)):
				has_content = true
				break
	if has_content or _had_visible_draw:
		_had_visible_draw = has_content
		queue_redraw()

func _draw() -> void:
	if world_data == null:
		return
	var font := ThemeDB.fallback_font

	# 1. Charted & nearby coastal World Discoveries
	var use_cull := _view_rect.has_area()
	for d in world_data.discoveries:
		var wp: Vector2 = d["world_pos"]
		var dist := _ship_pos.distance_to(wp)
		if dist > 2200.0 or (use_cull and not _view_rect.has_point(wp)):
			continue
		var is_disc := bool(d.get("discovered", false))
		var pulse := 0.5 + 0.5 * sin(_t * 3.2 + wp.x * 0.01)
		if is_disc:
			# Warm golden astrolabe star for charted marvels
			var col := Color(0.98, 0.84, 0.36, 0.90)
			draw_arc(wp, 18.0 + pulse * 4.0, 0.0, TAU, 24, Color(0.98, 0.84, 0.36, 0.38), 1.6, true)
			_draw_star(wp, 11.0, 4.5, col)
			var nm: String = String(d["name"])
			var sz := font.get_string_size(nm, HORIZONTAL_ALIGNMENT_LEFT, -1, 11)
			draw_rect(Rect2(wp.x - sz.x * 0.5 - 6.0, wp.y + 14.0, sz.x + 12.0, 18.0), Color(0.10, 0.08, 0.06, 0.78), true)
			draw_string(font, Vector2(wp.x - sz.x * 0.5, wp.y + 27.0), nm, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(0.99, 0.92, 0.66))
		elif dist < 1100.0:
			# Mysterious golden sea shimmer hinting an uncharted wonder is close!
			var vis := clampf(1.0 - (dist - 420.0) / 680.0, 0.15, 0.95)
			draw_arc(wp, 14.0 + pulse * 10.0, 0.0, TAU, 24, Color(0.98, 0.90, 0.56, 0.42 * vis), 1.8, true)
			_draw_star(wp, 7.0 + pulse * 2.5, 2.8, Color(1.0, 0.94, 0.68, 0.80 * vis))
			if dist < 660.0:
				var prompt := "? Uncharted Wonder [Q] Spyglass"
				var psz := font.get_string_size(prompt, HORIZONTAL_ALIGNMENT_LEFT, -1, 11)
				draw_string(font, Vector2(wp.x - psz.x * 0.5, wp.y - 18.0), prompt, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(1.0, 0.93, 0.62, 0.92))

	# 2. Active [Q] Spyglass brass sweep ring & bearing arrow
	if _spyglass_timer > 0.0:
		var prog := 1.0 - (_spyglass_timer / 2.8)
		var alpha := clampf(_spyglass_timer / 1.1, 0.0, 1.0)
		var ring_r := 45.0 + prog * 460.0
		draw_arc(_spyglass_origin, ring_r, 0.0, TAU, 48, Color(0.96, 0.84, 0.44, 0.48 * alpha), 2.0, true)
		if _spyglass_has_hint:
			var bdir := Vector2(cos(_spyglass_bearing), sin(_spyglass_bearing))
			var perp := Vector2(-bdir.y, bdir.x)
			var p1 := _spyglass_origin + bdir * 52.0
			var p2 := _spyglass_origin + bdir * 138.0
			draw_line(p1, p2, Color(0.98, 0.86, 0.38, 0.88 * alpha), 3.0, true)
			draw_colored_polygon(
				PackedVector2Array([p2 + bdir * 12.0, p2 - bdir * 6.0 + perp * 7.5, p2 - bdir * 6.0 - perp * 7.5]),
				Color(0.98, 0.86, 0.38, 0.94 * alpha)
			)

func _draw_star(center: Vector2, r_out: float, r_in: float, col: Color) -> void:
	var pts := PackedVector2Array()
	for i in range(8):
		var a := float(i) * PI * 0.25 - PI * 0.5
		var rad := r_out if (i % 2 == 0) else r_in
		pts.append(center + Vector2(cos(a), sin(a)) * rad)
	draw_colored_polygon(pts, col)
