class_name PortTown
extends Node2D

# Milestone 3 (Museum-Grade Living Painted 2.5D Waterfront):
# Full-canvas curated Salt Road gouache harbour paintings with calibrated
# perspective walkable stone quays, animated water shimmer, lantern halos,
# gliding seabirds, click-to-walk & WASD Captain navigation, and clickable
# glowing doorway plaques into Market, Tavern, Guild, Shipyard, and Ship!

signal door_entered(tab_id: String)
signal return_to_sea_requested()

const STAGE_W := 1360.0
const STAGE_H := 765.0

var port_data: Dictionary = {}
var economy: EconomyManager
var ship: ShipController
var active: bool = false
var tod: float = 0.42
var _arrival_line: String = ""

var _time: float = 0.0
var _walk_t: float = 0.35          # Normalized 0..1 position along the painted perspective stone quay!
var _walk_lateral: float = 0.0     # Subtle -1..+1 across-quay offset
var _target_t: float = 0.35
var _walking_to_target: bool = false
var _captain_facing: float = 1.0
var _captain_walk_phase: float = 0.0
var _captain_moving: bool = false
var _pending_door_tab: String = ""
var _nearby_door: Dictionary = {}
var _hover_door_id: String = ""

var _camera: Camera2D
var _bg_tex: Texture2D
var _scene_cfg: Dictionary = {}
var _gulls: Array[Dictionary] = []
var _water_glints: Array[Dictionary] = []
var _rng := RandomNumberGenerator.new()

var _hud_layer: CanvasLayer
var _hud_draw: Control

func setup(p_economy: EconomyManager, p_ship: ShipController) -> void:
	economy = p_economy
	ship = p_ship
	visible = false

	_camera = Camera2D.new()
	_camera.enabled = false
	_camera.position_smoothing_enabled = true
	_camera.position_smoothing_speed = 5.5
	_camera.limit_left = 0
	_camera.limit_top = 0
	_camera.limit_right = int(STAGE_W)
	_camera.limit_bottom = int(STAGE_H)
	add_child(_camera)

	_hud_layer = CanvasLayer.new()
	_hud_layer.layer = 12
	_hud_layer.visible = false
	add_child(_hud_layer)

	_hud_draw = _TownHudCanvas.new(self)
	_hud_draw.set_anchors_preset(Control.PRESET_FULL_RECT)
	_hud_draw.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_hud_layer.add_child(_hud_draw)

func enter_port(p_port: Dictionary, p_tod: float, p_day: int = 1) -> void:
	port_data = p_port
	tod = p_tod
	_arrival_line = CanonFlavor.arrival_line(String(p_port.get("id", "")), p_day)
	active = true
	visible = true
	_hud_layer.visible = true
	_camera.enabled = true
	_camera.make_current()

	_rng.seed = hash(String(port_data.get("id", "porto_novo"))) ^ 1519
	_scene_cfg = _select_scene_config(String(port_data.get("id", "")), String(port_data.get("region", "Mediterranean")), tod)
	_bg_tex = load(String(_scene_cfg["tex"])) as Texture2D

	# Spawn Captain near the moored ship / pier end of the stone quay
	_walk_t = float(_scene_cfg.get("spawn_t", 0.72))
	_walk_lateral = 0.0
	_target_t = _walk_t
	_walking_to_target = false
	_pending_door_tab = ""
	_hover_door_id = ""

	var cap_pos := _get_captain_pos()
	_camera.position = _compute_cam_target(cap_pos)
	_camera.reset_smoothing()

	_spawn_atmosphere()
	queue_redraw()
	_hud_draw.queue_redraw()

func exit_port() -> void:
	active = false
	visible = false
	_hud_layer.visible = false
	_camera.enabled = false

func _get_night_factor() -> float:
	var sun_elev := sin((tod - 0.25) * TAU)
	return clampf(smoothstep(0.18, -0.30, sun_elev), 0.0, 1.0)

func _select_scene_config(port_id: String, region: String, p_tod: float) -> Dictionary:
	var night := clampf(smoothstep(0.18, -0.30, sin((p_tod - 0.25) * TAU)), 0.0, 1.0)

	# Bespoke per-port Salt Road panorama drop-in path (all 20 unique painted harbours!)
	var bespoke_path := "res://assets/art/ports/port_%s.png" % port_id
	if ResourceLoader.exists(bespoke_path):
		return _build_bespoke_port_config(port_id, bespoke_path)

	if night > 0.58:
		return {
			"tex": "res://assets/art/quays/quay_night.png",
			"p0": Vector2(0.10, 0.74), "p1": Vector2(0.70, 0.67),
			"s0": 1.15, "s1": 0.62, "spawn_t": 0.78,
			"water_rect": Rect2(0.42, 0.66, 0.56, 0.34),
			"lamps": [Vector2(0.18, 0.37), Vector2(0.495, 0.51), Vector2(0.58, 0.53), Vector2(0.89, 0.33)],
			"doors": [
				{"id": "market", "name": "Market Exchange", "key": "1", "uv": Vector2(0.075, 0.60), "t": 0.06},
				{"id": "tavern", "name": "Harbour Tavern", "key": "2", "uv": Vector2(0.27, 0.62), "t": 0.29},
				{"id": "guild", "name": "Merchant Guild", "key": "3", "uv": Vector2(0.47, 0.60), "t": 0.56},
				{"id": "shipyard", "name": "Master Shipyard", "key": "4", "uv": Vector2(0.58, 0.59), "t": 0.72},
				{"id": "__sail__", "name": "Board Ship & Sail", "key": "E", "uv": Vector2(0.76, 0.72), "t": 0.92},
			],
		}

	var has_bespoke := false

	match region:
		"North Atlantic":
			return {
				"tex": bespoke_path if has_bespoke else "res://assets/art/quays/quay_north_atlantic.png",
				"p0": Vector2(0.84, 0.80), "p1": Vector2(0.35, 0.72),
				"s0": 1.15, "s1": 0.64, "spawn_t": 0.82,
				"water_rect": Rect2(0.06, 0.70, 0.34, 0.30),
				"lamps": [],
				"doors": [
					{"id": "market", "name": "Market Exchange", "key": "1", "uv": Vector2(0.75, 0.60), "t": 0.14},
					{"id": "tavern", "name": "Harbour Tavern", "key": "2", "uv": Vector2(0.65, 0.63), "t": 0.34},
					{"id": "guild", "name": "Merchant Guild", "key": "3", "uv": Vector2(0.48, 0.64), "t": 0.66},
					{"id": "shipyard", "name": "Master Shipyard", "key": "4", "uv": Vector2(0.38, 0.65), "t": 0.84},
					{"id": "__sail__", "name": "Board Ship & Sail", "key": "E", "uv": Vector2(0.24, 0.73), "t": 0.98},
				],
			}
		"West Africa":
			return {
				"tex": bespoke_path if has_bespoke else "res://assets/art/quays/quay_west_africa.png",
				"p0": Vector2(0.28, 0.72), "p1": Vector2(0.82, 0.49),
				"s0": 1.16, "s1": 0.60, "spawn_t": 0.86,
				"water_rect": Rect2(0.78, 0.45, 0.22, 0.55),
				"lamps": [],
				"doors": [
					{"id": "market", "name": "Market Exchange", "key": "1", "uv": Vector2(0.40, 0.48), "t": 0.18},
					{"id": "tavern", "name": "Harbour Tavern", "key": "2", "uv": Vector2(0.61, 0.43), "t": 0.54},
					{"id": "guild", "name": "Merchant Guild", "key": "3", "uv": Vector2(0.71, 0.41), "t": 0.72},
					{"id": "shipyard", "name": "Master Shipyard", "key": "4", "uv": Vector2(0.80, 0.39), "t": 0.86},
					{"id": "__sail__", "name": "Board Ship & Sail", "key": "E", "uv": Vector2(0.92, 0.42), "t": 0.98},
				],
			}
		"East Indies":
			return {
				"tex": bespoke_path if has_bespoke else "res://assets/art/quays/quay_east_indies.png",
				"p0": Vector2(0.38, 0.78), "p1": Vector2(0.76, 0.65),
				"s0": 1.14, "s1": 0.74, "spawn_t": 0.14,
				"water_rect": Rect2(0.0, 0.50, 0.36, 0.50),
				"lamps": [],
				"doors": [
					{"id": "__sail__", "name": "Board Ship & Sail", "key": "E", "uv": Vector2(0.23, 0.51), "t": 0.05},
					{"id": "shipyard", "name": "Master Shipyard", "key": "4", "uv": Vector2(0.46, 0.56), "t": 0.28},
					{"id": "market", "name": "Market Exchange", "key": "1", "uv": Vector2(0.54, 0.47), "t": 0.50},
					{"id": "guild", "name": "Merchant Guild", "key": "3", "uv": Vector2(0.65, 0.52), "t": 0.72},
					{"id": "tavern", "name": "Harbour Tavern", "key": "2", "uv": Vector2(0.79, 0.45), "t": 0.94},
				],
			}
		"South Seas":
			return {
				"tex": bespoke_path if has_bespoke else "res://assets/art/quays/quay_south_seas.png",
				"p0": Vector2(0.08, 0.73), "p1": Vector2(0.90, 0.73),
				"s0": 0.96, "s1": 0.96, "spawn_t": 0.78,
				"water_rect": Rect2(0.0, 0.78, 1.0, 0.22),
				"lamps": [Vector2(0.34, 0.51), Vector2(0.66, 0.51)],
				"doors": [
					{"id": "market", "name": "Market Exchange", "key": "1", "uv": Vector2(0.06, 0.63), "t": 0.06},
					{"id": "tavern", "name": "Harbour Tavern", "key": "2", "uv": Vector2(0.34, 0.62), "t": 0.34},
					{"id": "guild", "name": "Merchant Guild", "key": "3", "uv": Vector2(0.495, 0.62), "t": 0.50},
					{"id": "__sail__", "name": "Board Ship & Sail", "key": "E", "uv": Vector2(0.75, 0.72), "t": 0.76},
					{"id": "shipyard", "name": "Master Shipyard", "key": "4", "uv": Vector2(0.94, 0.63), "t": 0.94},
				],
			}
		_:
			# Mediterranean (Porto Novo iconic Salt Road sunlit quay!)
			var med_tex := "res://assets/art/quays/quay_med_day.png"
			if has_bespoke:
				med_tex = bespoke_path
			return {
				"tex": med_tex,
				"p0": Vector2(0.14, 0.79), "p1": Vector2(0.76, 0.72),
				"s0": 1.18, "s1": 0.68, "spawn_t": 0.84,
				"water_rect": Rect2(0.48, 0.74, 0.52, 0.26),
				"lamps": [],
				"doors": [
					{"id": "market", "name": "Market Exchange", "key": "1", "uv": Vector2(0.28, 0.65), "t": 0.20},
					{"id": "tavern", "name": "Harbour Tavern", "key": "2", "uv": Vector2(0.435, 0.65), "t": 0.44},
					{"id": "guild", "name": "Merchant Guild", "key": "3", "uv": Vector2(0.54, 0.65), "t": 0.62},
					{"id": "shipyard", "name": "Master Shipyard", "key": "4", "uv": Vector2(0.625, 0.65), "t": 0.76},
					{"id": "__sail__", "name": "Board Ship & Sail", "key": "E", "uv": Vector2(0.76, 0.72), "t": 0.96},
				],
			}

func _make_doors(u0: Vector2, u1: Vector2, u2: Vector2, u3: Vector2, usail: Vector2) -> Array:
	return [
		{"id": "market", "name": "Market Exchange", "key": "1", "uv": u0, "t": 0.14},
		{"id": "tavern", "name": "Harbour Tavern", "key": "2", "uv": u1, "t": 0.36},
		{"id": "guild", "name": "Merchant Guild", "key": "3", "uv": u2, "t": 0.58},
		{"id": "shipyard", "name": "Master Shipyard", "key": "4", "uv": u3, "t": 0.78},
		{"id": "__sail__", "name": "Board Ship & Sail", "key": "E", "uv": usail, "t": 0.94},
	]

func _build_bespoke_port_config(port_id: String, tex_path: String) -> Dictionary:
	# Per-port calibrated perspective stone-quay walk paths & painted building doorway anchors (all 20 Salt Road ports!)
	match port_id:
		"porto_novo":
			return {
				"tex": tex_path, "p0": Vector2(0.08, 0.71), "p1": Vector2(0.75, 0.62), "s0": 1.12, "s1": 0.68, "spawn_t": 0.84,
				"water_rect": Rect2(0.0, 0.74, 1.0, 0.26), "lamps": [],
				"doors": _make_doors(Vector2(0.14, 0.58), Vector2(0.30, 0.57), Vector2(0.46, 0.56), Vector2(0.60, 0.56), Vector2(0.76, 0.64)),
			}
		"al_manar":
			return {
				"tex": tex_path, "p0": Vector2(0.14, 0.84), "p1": Vector2(0.74, 0.65), "s0": 1.16, "s1": 0.66, "spawn_t": 0.84,
				"water_rect": Rect2(0.56, 0.65, 0.44, 0.35), "lamps": [],
				"doors": _make_doors(Vector2(0.14, 0.66), Vector2(0.31, 0.61), Vector2(0.47, 0.57), Vector2(0.62, 0.55), Vector2(0.77, 0.65)),
			}
		"silva_bay":
			return {
				"tex": tex_path, "p0": Vector2(0.44, 0.84), "p1": Vector2(0.76, 0.63), "s0": 1.14, "s1": 0.68, "spawn_t": 0.84,
				"water_rect": Rect2(0.0, 0.54, 0.42, 0.46), "lamps": [],
				"doors": _make_doors(Vector2(0.84, 0.55), Vector2(0.72, 0.55), Vector2(0.60, 0.58), Vector2(0.48, 0.68), Vector2(0.32, 0.76)),
			}
		"corsairs_rest":
			return {
				"tex": tex_path, "p0": Vector2(0.88, 0.84), "p1": Vector2(0.46, 0.64), "s0": 1.15, "s1": 0.66, "spawn_t": 0.84,
				"water_rect": Rect2(0.0, 0.52, 0.48, 0.48), "lamps": [],
				"doors": _make_doors(Vector2(0.88, 0.62), Vector2(0.76, 0.58), Vector2(0.65, 0.55), Vector2(0.54, 0.56), Vector2(0.42, 0.66)),
			}
		"ironhaven":
			return {
				"tex": tex_path, "p0": Vector2(0.82, 0.86), "p1": Vector2(0.36, 0.62), "s0": 1.16, "s1": 0.66, "spawn_t": 0.84,
				"water_rect": Rect2(0.0, 0.56, 0.36, 0.44), "lamps": [],
				"doors": _make_doors(Vector2(0.84, 0.58), Vector2(0.70, 0.56), Vector2(0.56, 0.54), Vector2(0.44, 0.54), Vector2(0.32, 0.65)),
			}
		"stormwall":
			return {
				"tex": tex_path, "p0": Vector2(0.90, 0.80), "p1": Vector2(0.44, 0.68), "s0": 1.14, "s1": 0.68, "spawn_t": 0.84,
				"water_rect": Rect2(0.0, 0.50, 0.44, 0.50), "lamps": [],
				"doors": _make_doors(Vector2(0.90, 0.58), Vector2(0.76, 0.56), Vector2(0.62, 0.54), Vector2(0.50, 0.54), Vector2(0.38, 0.70)),
			}
		"thornport":
			return {
				"tex": tex_path, "p0": Vector2(0.84, 0.86), "p1": Vector2(0.34, 0.62), "s0": 1.16, "s1": 0.66, "spawn_t": 0.84,
				"water_rect": Rect2(0.0, 0.56, 0.36, 0.44), "lamps": [],
				"doors": _make_doors(Vector2(0.86, 0.56), Vector2(0.72, 0.54), Vector2(0.58, 0.52), Vector2(0.45, 0.54), Vector2(0.32, 0.64)),
			}
		"sun_harbor":
			return {
				"tex": tex_path, "p0": Vector2(0.76, 0.88), "p1": Vector2(0.46, 0.56), "s0": 1.16, "s1": 0.64, "spawn_t": 0.84,
				"water_rect": Rect2(0.0, 0.46, 0.44, 0.54), "lamps": [],
				"doors": _make_doors(Vector2(0.86, 0.56), Vector2(0.74, 0.50), Vector2(0.64, 0.46), Vector2(0.54, 0.44), Vector2(0.40, 0.66)),
			}
		"palm_cove":
			return {
				"tex": tex_path, "p0": Vector2(0.86, 0.82), "p1": Vector2(0.24, 0.66), "s0": 1.14, "s1": 0.68, "spawn_t": 0.84,
				"water_rect": Rect2(0.0, 0.66, 0.42, 0.34), "lamps": [Vector2(0.75, 0.72)],
				"doors": _make_doors(Vector2(0.82, 0.58), Vector2(0.66, 0.56), Vector2(0.50, 0.54), Vector2(0.36, 0.56), Vector2(0.20, 0.68)),
			}
		"iron_point":
			return {
				"tex": tex_path, "p0": Vector2(0.88, 0.78), "p1": Vector2(0.36, 0.60), "s0": 1.14, "s1": 0.68, "spawn_t": 0.84,
				"water_rect": Rect2(0.0, 0.54, 0.44, 0.46), "lamps": [],
				"doors": _make_doors(Vector2(0.88, 0.56), Vector2(0.74, 0.54), Vector2(0.60, 0.52), Vector2(0.46, 0.54), Vector2(0.32, 0.68)),
			}
		"pearl_shallows":
			return {
				"tex": tex_path, "p0": Vector2(0.88, 0.66), "p1": Vector2(0.30, 0.46), "s0": 1.12, "s1": 0.64, "spawn_t": 0.84,
				"water_rect": Rect2(0.0, 0.46, 0.58, 0.54), "lamps": [],
				"doors": _make_doors(Vector2(0.88, 0.44), Vector2(0.74, 0.40), Vector2(0.60, 0.38), Vector2(0.46, 0.36), Vector2(0.30, 0.54)),
			}
		"jade_port":
			return {
				"tex": tex_path, "p0": Vector2(0.88, 0.67), "p1": Vector2(0.46, 0.49), "s0": 1.14, "s1": 0.66, "spawn_t": 0.72,
				"water_rect": Rect2(0.0, 0.52, 0.34, 0.48), "lamps": [],
				"doors": _make_doors(Vector2(0.88, 0.52), Vector2(0.74, 0.48), Vector2(0.60, 0.45), Vector2(0.48, 0.46), Vector2(0.32, 0.58)),
			}
		"monsoon_reach":
			return {
				"tex": tex_path, "p0": Vector2(0.82, 0.84), "p1": Vector2(0.26, 0.62), "s0": 1.16, "s1": 0.66, "spawn_t": 0.84,
				"water_rect": Rect2(0.0, 0.56, 0.30, 0.44), "lamps": [Vector2(0.91, 0.42), Vector2(0.68, 0.44), Vector2(0.49, 0.47)],
				"doors": _make_doors(Vector2(0.84, 0.54), Vector2(0.68, 0.52), Vector2(0.52, 0.50), Vector2(0.38, 0.52), Vector2(0.22, 0.64)),
			}
		"silk_haven":
			return {
				"tex": tex_path, "p0": Vector2(0.76, 0.84), "p1": Vector2(0.46, 0.58), "s0": 1.14, "s1": 0.66, "spawn_t": 0.84,
				"water_rect": Rect2(0.0, 0.52, 0.44, 0.48), "lamps": [],
				"doors": _make_doors(Vector2(0.88, 0.52), Vector2(0.76, 0.48), Vector2(0.64, 0.46), Vector2(0.54, 0.46), Vector2(0.40, 0.64)),
			}
		"crosswind_isle":
			return {
				"tex": tex_path, "p0": Vector2(0.84, 0.78), "p1": Vector2(0.30, 0.60), "s0": 1.14, "s1": 0.66, "spawn_t": 0.84,
				"water_rect": Rect2(0.0, 0.54, 0.42, 0.46), "lamps": [],
				"doors": _make_doors(Vector2(0.86, 0.52), Vector2(0.72, 0.50), Vector2(0.58, 0.48), Vector2(0.44, 0.50), Vector2(0.28, 0.64)),
			}
		"dragons_gate":
			return {
				"tex": tex_path, "p0": Vector2(0.18, 0.76), "p1": Vector2(0.68, 0.60), "s0": 1.14, "s1": 0.68, "spawn_t": 0.84,
				"water_rect": Rect2(0.0, 0.65, 1.0, 0.35), "lamps": [],
				"doors": _make_doors(Vector2(0.18, 0.60), Vector2(0.33, 0.53), Vector2(0.47, 0.52), Vector2(0.60, 0.55), Vector2(0.74, 0.62)),
			}
		"spice_narrows":
			return {
				"tex": tex_path, "p0": Vector2(0.86, 0.82), "p1": Vector2(0.46, 0.62), "s0": 1.15, "s1": 0.68, "spawn_t": 0.84,
				"water_rect": Rect2(0.0, 0.52, 0.44, 0.48), "lamps": [],
				"doors": _make_doors(Vector2(0.88, 0.56), Vector2(0.76, 0.54), Vector2(0.64, 0.52), Vector2(0.52, 0.54), Vector2(0.38, 0.66)),
			}
		"ember_isle":
			return {
				"tex": tex_path, "p0": Vector2(0.82, 0.86), "p1": Vector2(0.40, 0.64), "s0": 1.14, "s1": 0.68, "spawn_t": 0.84,
				"water_rect": Rect2(0.0, 0.54, 0.44, 0.46), "lamps": [],
				"doors": _make_doors(Vector2(0.88, 0.56), Vector2(0.76, 0.54), Vector2(0.64, 0.54), Vector2(0.52, 0.56), Vector2(0.36, 0.66)),
			}
		"typhoon_anchorage":
			return {
				"tex": tex_path, "p0": Vector2(0.24, 0.74), "p1": Vector2(0.74, 0.60), "s0": 1.10, "s1": 0.66, "spawn_t": 0.84,
				"water_rect": Rect2(0.0, 0.52, 0.55, 0.48), "lamps": [],
				"doors": _make_doors(Vector2(0.36, 0.66), Vector2(0.50, 0.58), Vector2(0.62, 0.54), Vector2(0.74, 0.54), Vector2(0.24, 0.74)),
			}
		"coral_throne":
			return {
				"tex": tex_path, "p0": Vector2(0.88, 0.76), "p1": Vector2(0.48, 0.56), "s0": 1.12, "s1": 0.66, "spawn_t": 0.84,
				"water_rect": Rect2(0.0, 0.48, 0.52, 0.52), "lamps": [],
				"doors": _make_doors(Vector2(0.90, 0.46), Vector2(0.78, 0.44), Vector2(0.66, 0.44), Vector2(0.54, 0.44), Vector2(0.42, 0.60)),
			}
		_:
			return {
				"tex": tex_path, "p0": Vector2(0.10, 0.74), "p1": Vector2(0.90, 0.74), "s0": 0.96, "s1": 0.96, "spawn_t": 0.82,
				"water_rect": Rect2(0.0, 0.78, 1.0, 0.22), "lamps": [],
				"doors": _make_doors(Vector2(0.16, 0.62), Vector2(0.36, 0.62), Vector2(0.56, 0.62), Vector2(0.75, 0.62), Vector2(0.90, 0.72)),
			}

func _spawn_atmosphere() -> void:
	_gulls.clear()
	for i in range(5):
		_gulls.append({
			"pos": Vector2(_rng.randf_range(80.0, STAGE_W - 80.0), _rng.randf_range(55.0, 210.0)),
			"vx": _rng.randf_range(22.0, 42.0) * (1.0 if i % 2 == 0 else -1.0),
			"phase": _rng.randf_range(0.0, TAU),
		})
	_water_glints.clear()
	var wr: Rect2 = _scene_cfg.get("water_rect", Rect2(0.5, 0.75, 0.5, 0.25))
	for i in range(18):
		_water_glints.append({
			"u": wr.position.x + _rng.randf() * wr.size.x,
			"v": wr.position.y + _rng.randf() * wr.size.y,
			"len": _rng.randf_range(16.0, 42.0),
			"phase": _rng.randf_range(0.0, TAU),
		})

func _get_captain_pos() -> Vector2:
	var p0: Vector2 = _scene_cfg.get("p0", Vector2(0.15, 0.78))
	var p1: Vector2 = _scene_cfg.get("p1", Vector2(0.78, 0.72))
	var base_uv := p0.lerp(p1, _walk_t)
	var px := Vector2(base_uv.x * STAGE_W, base_uv.y * STAGE_H)
	px.y += _walk_lateral * 14.0
	return px

func _get_captain_scale() -> float:
	var s0 := float(_scene_cfg.get("s0", 1.15))
	var s1 := float(_scene_cfg.get("s1", 0.68))
	return lerpf(s0, s1, _walk_t)

func _compute_cam_target(cap_pos: Vector2) -> Vector2:
	return Vector2(clampf(cap_pos.x, 640.0, STAGE_W - 640.0), clampf(cap_pos.y - 60.0, 360.0, STAGE_H - 360.0))

func handle_town_input(event: InputEvent, desk_open: bool) -> bool:
	if not active or desk_open:
		return false
	if event is InputEventMouseMotion:
		var mp := get_global_mouse_position()
		_hover_door_id = ""
		var doors: Array = _scene_cfg.get("doors", [])
		for d in doors:
			var dp := Vector2(Vector2(d["uv"]).x * STAGE_W, Vector2(d["uv"]).y * STAGE_H)
			if mp.distance_to(dp) < 62.0:
				_hover_door_id = String(d["id"])
				break
		return false
	elif event is InputEventMouseButton:
		var mb := event as InputEventMouseButton
		if mb.button_index == MOUSE_BUTTON_LEFT and mb.pressed:
			var click := get_global_mouse_position()
			var doors: Array = _scene_cfg.get("doors", [])
			for d in doors:
				var dp := Vector2(Vector2(d["uv"]).x * STAGE_W, Vector2(d["uv"]).y * STAGE_H)
				if click.distance_to(dp) < 68.0:
					# Clamp into the walkable quay range: a door anchored past the
					# clamp would otherwise leave the captain walking in place and
					# the pending door would never open.
					_target_t = clampf(float(d["t"]), 0.04, 0.96)
					_walking_to_target = true
					_pending_door_tab = String(d["id"])
					return true
			# Otherwise project click onto the painted perspective quay line!
			var p0 := Vector2(_scene_cfg["p0"]) * Vector2(STAGE_W, STAGE_H)
			var p1 := Vector2(_scene_cfg["p1"]) * Vector2(STAGE_W, STAGE_H)
			var seg := p1 - p0
			var len2 := maxf(seg.length_squared(), 1.0)
			_target_t = clampf((click - p0).dot(seg) / len2, 0.04, 0.96)
			_walking_to_target = true
			_pending_door_tab = ""
			return true
	elif event is InputEventKey:
		var ke := event as InputEventKey
		if ke.pressed and not ke.echo:
			match ke.keycode:
				KEY_E, KEY_ENTER:
					if not _nearby_door.is_empty():
						var did: String = String(_nearby_door["id"])
						if did == "__sail__":
							return_to_sea_requested.emit()
						else:
							door_entered.emit(did)
						return true
				KEY_1:
					door_entered.emit("market")
					return true
				KEY_2:
					door_entered.emit("tavern")
					return true
				KEY_3:
					door_entered.emit("guild")
					return true
				KEY_4:
					door_entered.emit("shipyard")
					return true
				KEY_5:
					door_entered.emit("saves")
					return true
				KEY_ESCAPE:
					return_to_sea_requested.emit()
					return true
	return false

func step_town(dt: float, p_tod: float, desk_open: bool) -> void:
	if not active:
		return
	_time += dt
	tod = p_tod

	_captain_moving = false
	var p0: Vector2 = _scene_cfg.get("p0", Vector2(0.15, 0.78))
	var p1: Vector2 = _scene_cfg.get("p1", Vector2(0.78, 0.72))
	var dir_x_sign := 1.0 if p1.x >= p0.x else -1.0

	if not desk_open:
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

		if absf(ix) > 0.01 or absf(iy) > 0.01:
			_walking_to_target = false
			_pending_door_tab = ""
			_walk_t = clampf(_walk_t + ix * dir_x_sign * 0.28 * dt, 0.04, 0.96)
			_walk_lateral = clampf(_walk_lateral + iy * 1.4 * dt, -1.0, 1.0)
			if absf(ix) > 0.01:
				_captain_facing = 1.0 if ix > 0.0 else -1.0
			_captain_moving = true
		elif _walking_to_target:
			var diff := _target_t - _walk_t
			if absf(diff) <= 0.018:
				_walk_t = _target_t
				_walking_to_target = false
				if not _pending_door_tab.is_empty():
					var act := _pending_door_tab
					_pending_door_tab = ""
					if act == "__sail__":
						return_to_sea_requested.emit()
					else:
						door_entered.emit(act)
			else:
				var sgn := 1.0 if diff > 0.0 else -1.0
				_walk_t = clampf(_walk_t + sgn * 0.34 * dt, 0.04, 0.96)
				_walk_lateral = lerpf(_walk_lateral, 0.0, 5.0 * dt)
				_captain_facing = sgn * dir_x_sign
				_captain_moving = true

	if _captain_moving:
		_captain_walk_phase += dt * 10.5
	else:
		_captain_walk_phase = lerpf(_captain_walk_phase, 0.0, 8.0 * dt)

	# Detect nearest interactive doorway along the painted quay
	_nearby_door = {}
	var best_dt := 0.095
	for d in _scene_cfg.get("doors", []):
		var ddist := absf(_walk_t - float(d["t"]))
		if ddist < best_dt:
			best_dt = ddist
			_nearby_door = d

	# Drift seabirds
	for g in _gulls:
		var gp: Vector2 = g["pos"]
		gp.x += float(g["vx"]) * dt
		gp.y += sin(_time * 2.2 + float(g["phase"])) * 6.0 * dt
		if gp.x > STAGE_W + 40.0:
			gp.x = -35.0
		elif gp.x < -40.0:
			gp.x = STAGE_W + 35.0
		g["pos"] = gp

	var cap_pos := _get_captain_pos()
	_camera.position = _camera.position.lerp(_compute_cam_target(cap_pos), clampf(6.0 * dt, 0.0, 1.0))

	queue_redraw()
	_hud_draw.queue_redraw()

func _draw() -> void:
	if not active or _bg_tex == null:
		return
	var font := ThemeDB.fallback_font
	var night := _get_night_factor()
	var dusk := clampf(1.0 - absf(tod - 0.72) / 0.14, 0.0, 1.0)

	# 1. Full-canvas Museum-Grade Painted Salt Road Waterfront!
	var tint := Color(1.0, 1.0, 1.0).lerp(Color(1.06, 0.90, 0.76), dusk * 0.45)
	if night > 0.04 and String(_scene_cfg.get("tex", "")) != "res://assets/art/quays/quay_night.png":
		tint = tint.lerp(Color(0.54, 0.62, 0.84), night * 0.62)
	draw_texture_rect(_bg_tex, Rect2(Vector2.ZERO, Vector2(STAGE_W, STAGE_H)), false, tint)

	# 2. Animated Harbour Water Shimmer Glints over the Painted Water!
	for gl in _water_glints:
		var gx := float(gl["u"]) * STAGE_W + sin(_time * 1.1 + float(gl["phase"])) * 12.0
		var gy := float(gl["v"]) * STAGE_H
		var pulse := 0.5 + 0.5 * sin(_time * 2.4 + float(gl["phase"]))
		var gl_col := Color(1.0, 0.96, 0.84, 0.24 * pulse) if night < 0.5 else Color(1.0, 0.80, 0.36, 0.28 * pulse)
		draw_line(Vector2(gx, gy), Vector2(gx + float(gl["len"]) * (0.6 + 0.4 * pulse), gy), gl_col, 2.0)

	# 3. Warm Pulsing Lantern Glows on Night / Dusk Quay Paintings
	for lp in _scene_cfg.get("lamps", []):
		var lpos := Vector2(Vector2(lp).x * STAGE_W, Vector2(lp).y * STAGE_H)
		var flick := 0.85 + 0.15 * sin(_time * 5.2 + lpos.x * 0.03)
		draw_circle(lpos, 42.0 * flick, Color(1.0, 0.76, 0.30, 0.16 * flick))
		draw_circle(lpos, 18.0 * flick, Color(1.0, 0.90, 0.52, 0.26 * flick))

	# 4. Interactive Glowing Doorway & Gangplank Brass Markers (draw non-highlighted first, active/hovered LAST on top!)
	var doors: Array = _scene_cfg.get("doors", [])
	for pass_hl in [false, true]:
		for d in doors:
			var did: String = String(d["id"])
			var dp := Vector2(Vector2(d["uv"]).x * STAGE_W, Vector2(d["uv"]).y * STAGE_H)
			var is_near := (not _nearby_door.is_empty() and String(_nearby_door["id"]) == did)
			var is_hover := (_hover_door_id == did)
			var hl := is_near or is_hover
			if hl != pass_hl:
				continue
			var pulse := 0.5 + 0.5 * sin(_time * 3.8)

			# Subtle warm beacon ring on doorway/ship
			var r_col := Color(1.0, 0.86, 0.38, 0.90 if hl else 0.44)
			draw_arc(dp, (16.0 if hl else 10.5) + pulse * 3.0, 0.0, TAU, 24, r_col, 2.2 if hl else 1.4, true)
			draw_circle(dp, 4.5 if hl else 3.0, Color(1.0, 0.94, 0.64, 0.94 if hl else 0.65))

			# Clean Brass Sign Plaque floating above doorway (elevated & clamped inside canvas!)
			var lbl := ("[%s] %s" % [String(d["key"]), String(d["name"])]) if not is_near else ("Press [E] — %s" % String(d["name"]))
			var fsize := 13 if hl else 11
			var sz := font.get_string_size(lbl, HORIZONTAL_ALIGNMENT_CENTER, -1, fsize)
			var pw := sz.x + 20.0
			var ph := 25.0 if hl else 20.0
			var px := clampf(dp.x - pw * 0.5, 14.0, STAGE_W - pw - 14.0)
			var py := dp.y - (56.0 if hl else 35.0)
			var pr := Rect2(px, py, pw, ph)
			var bg := Color(0.16, 0.115, 0.072, 0.96) if hl else Color(0.09, 0.078, 0.064, 0.84)
			var brd := Color(0.99, 0.84, 0.40, 0.98) if hl else Color(0.76, 0.62, 0.34, 0.78)
			draw_rect(pr, bg, true)
			draw_rect(pr, brd, false, 2.0 if hl else 1.2)
			draw_string(font, Vector2(pr.position.x + 10.0, pr.position.y + (17.0 if hl else 14.0)), lbl, HORIZONTAL_ALIGNMENT_LEFT, -1, fsize, Color(1.0, 0.96, 0.80) if hl else Color(0.94, 0.89, 0.76))

	# 5. Perspective-Scaled Walkable Captain on the Painted Cobblestone Quay!
	var cpos := _get_captain_pos()
	var cscale := _get_captain_scale()
	_draw_captain(cpos, cscale, _captain_facing, _captain_walk_phase, night)

	# 6. Gliding Harbour Seagulls
	for g in _gulls:
		var gp: Vector2 = g["pos"]
		var flap := sin(_time * 6.0 + float(g["phase"])) * 4.5
		var gc := Color(0.98, 0.95, 0.88, 0.82 * (1.0 - night * 0.55))
		draw_line(gp + Vector2(-8.0, -flap), gp, gc, 1.8, true)
		draw_line(gp, gp + Vector2(8.0, -flap), gc, 1.8, true)

func _draw_captain(pos: Vector2, sc: float, facing: float, phase: float, night: float) -> void:
	var step := sin(phase) * 4.5 * sc
	var bob := absf(sin(phase)) * 2.2 * sc
	var coat := Color(0.13, 0.20, 0.32).lerp(Color(0.08, 0.11, 0.18), night * 0.45)
	var cape := Color(0.22, 0.16, 0.14).lerp(Color(0.10, 0.09, 0.12), night * 0.45)
	var sash := Color(0.72, 0.24, 0.18)
	var trim := Color(0.92, 0.76, 0.38)
	var skin := Color(0.84, 0.68, 0.54).lerp(Color(0.55, 0.48, 0.46), night * 0.40)

	# Warm ground shadow + subtle brass compass footing ring (plus hand-lantern halo at night!)
	draw_circle(pos + Vector2(0, 2.0 * sc), 13.5 * sc, Color(0.03, 0.03, 0.05, 0.46))
	draw_arc(pos + Vector2(0, 1.5 * sc), 16.5 * sc, 0.0, TAU, 24, Color(0.98, 0.84, 0.40, 0.62), 1.5, true)
	if night > 0.45:
		draw_circle(pos + Vector2(facing * 12.0 * sc, -24.0 * sc - bob), 26.0 * sc, Color(1.0, 0.80, 0.34, 0.24 * night))

	# Flowing sea-cloak behind shoulders
	var cape_pts := PackedVector2Array([
		pos + Vector2(-facing * 4.0 * sc, -39.0 * sc - bob),
		pos + Vector2(-facing * 15.0 * sc, -13.0 * sc - bob),
		pos + Vector2(facing * 5.0 * sc, -14.0 * sc - bob),
	])
	draw_colored_polygon(cape_pts, cape)

	# Boots
	draw_line(pos + Vector2(-3.8 * sc, -14.0 * sc - bob), pos + Vector2(-3.8 * sc + step, 2.0 * sc), Color(0.15, 0.11, 0.08), 3.8 * sc)
	draw_line(pos + Vector2(3.8 * sc, -14.0 * sc - bob), pos + Vector2(3.8 * sc - step, 2.0 * sc), Color(0.15, 0.11, 0.08), 3.8 * sc)

	# Tailored maritime coat + linen cravat + brass buttons
	var coat_pts := PackedVector2Array([
		pos + Vector2(-9.5 * sc, -40.0 * sc - bob),
		pos + Vector2(9.5 * sc, -40.0 * sc - bob),
		pos + Vector2(12.5 * sc, -11.0 * sc - bob),
		pos + Vector2(-12.5 * sc, -11.0 * sc - bob),
	])
	draw_colored_polygon(coat_pts, coat)
	draw_colored_polygon(PackedVector2Array([
		pos + Vector2(-3.2 * sc, -39.0 * sc - bob),
		pos + Vector2(3.2 * sc, -39.0 * sc - bob),
		pos + Vector2(0.0, -31.0 * sc - bob),
	]), Color(0.94, 0.90, 0.80))
	draw_line(pos + Vector2(-10.0 * sc, -24.0 * sc - bob), pos + Vector2(10.0 * sc, -24.0 * sc - bob), sash, 3.0 * sc)
	draw_line(pos + Vector2(facing * 1.5 * sc, -37.0 * sc - bob), pos + Vector2(facing * 1.5 * sc, -12.0 * sc - bob), trim, 1.8 * sc)

	# Head, hair & feathered Tricorne hat
	draw_circle(pos + Vector2(0, -47.0 * sc - bob), 7.0 * sc, skin)
	var hat_pts := PackedVector2Array([
		pos + Vector2(-13.5 * sc, -51.0 * sc - bob),
		pos + Vector2(facing * 4.0 * sc, -61.0 * sc - bob),
		pos + Vector2(13.5 * sc, -51.0 * sc - bob),
	])
	draw_colored_polygon(hat_pts, Color(0.12, 0.11, 0.14))
	draw_line(pos + Vector2(-12.5 * sc, -51.0 * sc - bob), pos + Vector2(12.5 * sc, -51.0 * sc - bob), trim, 1.8 * sc)
	draw_line(pos + Vector2(-facing * 6.0 * sc, -56.0 * sc - bob), pos + Vector2(-facing * 14.0 * sc, -64.0 * sc - bob), Color(0.94, 0.90, 0.78), 2.2 * sc)

class _TownHudCanvas extends Control:
	var town: PortTown
	func _init(p_town: PortTown) -> void:
		town = p_town

	func _draw() -> void:
		if not town.active:
			return
		var vp := get_viewport_rect().size
		var font := ThemeDB.fallback_font

		# Top-Left Port Banner (third line carries the canon dockside arrival flavor)
		var tip := town._arrival_line
		if tip.is_empty():
			tip = "Walk the stone quay or click any painted doorway to enter."
		var tip_sz := font.get_string_size(tip, HORIZONTAL_ALIGNMENT_LEFT, -1, 11)
		var tl := Rect2(18.0, 18.0, maxf(396.0, tip_sz.x + 30.0), 74.0)
		draw_rect(tl, Color(0.09, 0.078, 0.064, 0.90), true)
		draw_rect(tl, Color(0.84, 0.68, 0.36, 0.94), false, 1.8)
		var pname: String = String(town.port_data.get("name", "Port"))
		var reg: String = String(town.port_data.get("region", "")).to_upper()
		draw_string(font, Vector2(32.0, 39.0), "%s  ·  HARBOUR QUAY" % reg, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(0.90, 0.76, 0.44))
		draw_string(font, Vector2(32.0, 64.0), pname, HORIZONTAL_ALIGNMENT_LEFT, -1, 22, Color(0.98, 0.94, 0.84))
		draw_string(font, Vector2(32.0, 82.0), tip, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(0.82, 0.79, 0.70))

		# Top-Right Silver / Cargo / Ship strip
		var tr_w := 350.0
		var tr := Rect2(vp.x - tr_w - 18.0, 18.0, tr_w, 66.0)
		draw_rect(tr, Color(0.09, 0.078, 0.064, 0.90), true)
		draw_rect(tr, Color(0.84, 0.68, 0.36, 0.94), false, 1.8)
		var sname: String = String(town.ship.get_current_ship().get("name", "Vessel"))
		var cap_t := town.economy.get_effective_cargo_cap(town.ship.get_current_ship())
		draw_string(font, Vector2(tr.position.x + 14.0, 41.0), "%s  ·  %d silver" % [sname, town.ship.silver], HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color(0.97, 0.89, 0.62))
		draw_string(font, Vector2(tr.position.x + 14.0, 62.0), "Cargo %.1f/%.0ft  ·  Hull %d/%d  ·  Water %dd · Food %dd" % [
			town.economy.get_cargo_used_tons(), cap_t,
			int(round(town.ship.hull_hp)), int(round(town.ship.hull_max)),
			int(ceil(town.ship.water_days)), int(ceil(town.ship.food_days))
		], HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(0.76, 0.90, 0.86))

		# Bottom-Center Controls & Quick-Jump Bar
		var hint := "A/D or Click Quay: Walk  ·  E: Enter Building / Board Ship  ·  [1] Market  [2] Tavern  [3] Guild  [4] Shipyard  [5] Saves  ·  [Esc] Set Sail"
		var hsz := font.get_string_size(hint, HORIZONTAL_ALIGNMENT_CENTER, -1, 12)
		var hr := Rect2((vp.x - hsz.x - 28.0) * 0.5, vp.y - 40.0, hsz.x + 28.0, 26.0)
		draw_rect(hr, Color(0.09, 0.078, 0.064, 0.90), true)
		draw_rect(hr, Color(0.80, 0.64, 0.34, 0.88), false, 1.4)
		draw_string(font, Vector2(hr.position.x + 14.0, hr.position.y + 17.5), hint, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color(0.96, 0.91, 0.80))
