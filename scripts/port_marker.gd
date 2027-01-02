class_name PortMarker
extends Node2D

var port_data: Dictionary = {}
var discovered: bool = false
var is_approaching: bool = false
var wind_dir: Vector2 = Vector2.RIGHT
var night_factor: float = 0.0
var _time: float = 0.0

var _roof_color: Color = Color(0.72, 0.36, 0.25)
var _wall_color: Color = Color(0.84, 0.76, 0.62)
var _flag_color: Color = Color(0.82, 0.22, 0.18)
var _is_major: bool = false

func setup(data: Dictionary) -> void:
	port_data = data
	discovered = bool(data.get("discovered", false))
	position = data["town_pos"]
	_is_major = data["id"] in ["porto_novo", "al_manar", "ironhaven", "sun_harbor", "jade_port", "silk_haven", "coral_throne"]

	match String(data.get("region", "Mediterranean")):
		"North Atlantic":
			_roof_color = Color(0.32, 0.38, 0.44)
			_wall_color = Color(0.68, 0.66, 0.60)
			_flag_color = Color(0.24, 0.45, 0.72)
		"Mediterranean":
			_roof_color = Color(0.74, 0.35, 0.24)
			_wall_color = Color(0.87, 0.79, 0.63)
			_flag_color = Color(0.84, 0.62, 0.20)
		"West Africa":
			_roof_color = Color(0.66, 0.41, 0.24)
			_wall_color = Color(0.89, 0.80, 0.61)
			_flag_color = Color(0.82, 0.46, 0.18)
		"East Indies":
			_roof_color = Color(0.24, 0.44, 0.42)
			_wall_color = Color(0.85, 0.81, 0.70)
			_flag_color = Color(0.78, 0.22, 0.22)
		"South Seas":
			_roof_color = Color(0.56, 0.42, 0.28)
			_wall_color = Color(0.78, 0.71, 0.58)
			_flag_color = Color(0.22, 0.68, 0.62)

	if data["id"] == "corsairs_rest":
		_flag_color = Color(0.18, 0.16, 0.16)

	queue_redraw()

func update_visual(dt: float, p_wind_dir: Vector2, p_night: float, approaching: bool, in_view: bool = true) -> void:
	_time += dt
	wind_dir = p_wind_dir
	night_factor = p_night
	is_approaching = approaching
	visible = discovered and in_view
	if visible:
		queue_redraw()

func _draw() -> void:
	if not discovered:
		return

	var sea_dir: Vector2 = port_data.get("sea_dir", Vector2.DOWN)
	var dock_local: Vector2 = port_data["dock_pos"] - position
	var lit_scale := lerpf(1.0, 0.56, night_factor)
	var wall := _wall_color * Color(lit_scale, lit_scale, lerpf(1.0, 0.72, night_factor), 1.0)
	var roof := _roof_color * Color(lit_scale, lit_scale, lerpf(1.0, 0.72, night_factor), 1.0)
	var timber := Color(0.30, 0.22, 0.16) * lit_scale
	var shadow := Color(0.08, 0.08, 0.10, 0.36)

	# 1. Harbour anchorage ripple ring in the cove when approaching
	if is_approaching:
		var pulse := 0.5 + 0.5 * sin(_time * 3.6)
		draw_arc(dock_local, 36.0 + pulse * 6.0, 0.0, TAU, 36, Color(0.98, 0.84, 0.44, 0.65), 2.5, true)
		draw_arc(dock_local, 22.0, 0.0, TAU, 28, Color(0.98, 0.84, 0.44, 0.32), 1.5, true)

	# 2. Stone breakwater & wooden pier jutting from coastal town into the harbour cove
	var pier_end := sea_dir * 52.0
	var perp := Vector2(-sea_dir.y, sea_dir.x)
	var stone_col := Color(0.56, 0.53, 0.47) * lit_scale
	# Curved stone quay apron behind the pier
	draw_line(-perp * 26.0 + sea_dir * 12.0, perp * 26.0 + sea_dir * 12.0, Color(0.20, 0.18, 0.15, 0.55), 11.0)
	draw_line(-perp * 25.0 + sea_dir * 11.0, perp * 25.0 + sea_dir * 11.0, stone_col, 7.5)
	# Timber jetty
	draw_line(sea_dir * 10.0, pier_end, Color(0.18, 0.13, 0.09, 0.6), 12.0)
	draw_line(sea_dir * 10.0, pier_end, Color(0.48, 0.36, 0.24) * lit_scale, 8.0)
	for i in range(1, 6):
		var p := sea_dir * (10.0 + float(i) * 8.0)
		draw_line(p - perp * 5.0, p + perp * 5.0, timber, 1.5)
	draw_circle(pier_end + perp * 3.5, 2.2, timber)
	draw_circle(pier_end - perp * 3.5, 2.2, timber)

	# Tiny moored harbour skiff bobbing gently beside the pier
	var skiff_p := pier_end * 0.72 + perp * 14.0 + Vector2(0, sin(_time * 2.4 + position.x * 0.01) * 1.2)
	draw_circle(skiff_p, 3.8, Color(0.42, 0.28, 0.17) * lit_scale)
	draw_colored_polygon(PackedVector2Array([skiff_p + Vector2(0, -1), skiff_p + Vector2(0, -11), skiff_p + Vector2(6, -3)]), Color(0.92, 0.89, 0.79) * lit_scale)

	# Coastal greenery tufts framing the town
	var tree_col := Color(0.24, 0.42, 0.24) * lit_scale
	for tp in [Vector2(-32, -2), Vector2(-26, -12), Vector2(30, -4), Vector2(24, -14), Vector2(-18, -16)]:
		draw_circle(tp + Vector2(2, 2), 6.5, Color(0.08, 0.10, 0.08, 0.32))
		draw_circle(tp, 6.2, tree_col)
		draw_circle(tp + Vector2(-1.5, -1.5), 3.6, tree_col.lightened(0.16))

	# 3. Charming miniature oblique harbour town cluster (Salt Road palette: warm pitched gables & warehouse lean)
	var buildings := [
		[Vector2(-18, -6), Vector2(18, 13)],
		[Vector2(2, -10), Vector2(20, 16)],
		[Vector2(-8, 4), Vector2(16, 12)],
	]
	if _is_major:
		buildings.append([Vector2(-26, 2), Vector2(14, 11)])
		buildings.append([Vector2(18, 0), Vector2(15, 12)])

	for b in buildings:
		var bp: Vector2 = b[0]
		var bs: Vector2 = b[1]
		# Ground shadow
		draw_rect(Rect2(bp + Vector2(3, 3), bs), shadow)
		# Limewashed facade
		draw_rect(Rect2(bp, bs), wall)
		draw_rect(Rect2(bp, bs), Color(0.22, 0.17, 0.13, 0.8), false, 1.2)
		# Gable roof
		var roof_pts := PackedVector2Array([
			bp + Vector2(-2, 1),
			bp + Vector2(bs.x * 0.5, -7.5),
			bp + Vector2(bs.x + 2, 1),
		])
		draw_colored_polygon(roof_pts, roof)
		draw_polyline(roof_pts, Color(0.20, 0.14, 0.11, 0.8), 1.2)
		# Warm window glows (stronger at dusk & night!)
		var win_col := Color(0.18, 0.15, 0.13) if night_factor < 0.25 else Color(1.0, 0.80, 0.38, 0.95)
		draw_rect(Rect2(bp + Vector2(bs.x * 0.28, bs.y * 0.42), Vector2(3.5, 4.0)), win_col)
		draw_rect(Rect2(bp + Vector2(bs.x * 0.62, bs.y * 0.42), Vector2(3.5, 4.0)), win_col)

	# 4. Harbour beacon / watchtower + waving wind pennant
	var tower_base := Vector2(14, -14) if _is_major else Vector2(10, -10)
	draw_rect(Rect2(tower_base + Vector2(-3.5, -18), Vector2(7, 18)), wall.lightened(0.06))
	draw_rect(Rect2(tower_base + Vector2(-3.5, -18), Vector2(7, 18)), Color(0.20, 0.16, 0.12), false, 1.2)
	var lantern_pos := tower_base + Vector2(0, -20)
	# Warm lantern halo at dusk/night
	if night_factor > 0.12:
		var halo := 0.78 + 0.22 * sin(_time * 4.2 + position.x * 0.01)
		draw_circle(lantern_pos, 34.0 * night_factor * halo, Color(1.0, 0.78, 0.34, 0.14 * night_factor))
		draw_circle(lantern_pos, 14.0 * night_factor * halo, Color(1.0, 0.84, 0.45, 0.32 * night_factor))
		draw_circle(lantern_pos, 4.2, Color(1.0, 0.94, 0.68, 0.98))
	else:
		draw_circle(lantern_pos, 3.2, Color(0.95, 0.76, 0.32))

	# Flagstaff & waving pennant oriented with live wind
	var mast_top := Vector2(-12, -26)
	draw_line(Vector2(-12, -6), mast_top, timber, 1.6)
	var w_wave := Vector2(wind_dir.x, wind_dir.y * 0.45).normalized()
	var flutter := sin(_time * 7.5 + position.y * 0.02) * 2.4
	var flag_pts := PackedVector2Array([
		mast_top,
		mast_top + w_wave * 13.0 + Vector2(0, flutter),
		mast_top + Vector2(0, 5.5),
	])
	draw_colored_polygon(flag_pts, _flag_color)

	# 5. Crisp maritime parchment nameplate pill above the port
	var font := ThemeDB.fallback_font
	var port_name: String = port_data.get("name", "Port")
	var font_size := 14 if _is_major else 13
	var text_sz := font.get_string_size(port_name, HORIZONTAL_ALIGNMENT_CENTER, -1, font_size)
	var pill_w := text_sz.x + 18.0
	var pill_h := 22.0
	var pill_pos := Vector2(-pill_w * 0.5, -52.0)

	var bg_col := Color(0.12, 0.10, 0.08, 0.84) if not is_approaching else Color(0.24, 0.18, 0.10, 0.94)
	var border_col := Color(0.84, 0.71, 0.43, 0.9) if is_approaching else Color(0.68, 0.58, 0.40, 0.72)
	draw_rect(Rect2(pill_pos, Vector2(pill_w, pill_h)), bg_col, true)
	draw_rect(Rect2(pill_pos, Vector2(pill_w, pill_h)), border_col, false, 1.4)
	draw_string(
		font,
		Vector2(-text_sz.x * 0.5, pill_pos.y + 15.5),
		port_name,
		HORIZONTAL_ALIGNMENT_LEFT,
		-1,
		font_size,
		Color(0.96, 0.91, 0.79)
	)
