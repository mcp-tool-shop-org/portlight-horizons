class_name SaveManager
extends RefCounted

# Atomic 3-Slot + Dock Autosave persistence with .bak safety and DEFLATE fog compression.

const SAVE_DIR := "user://saves"
const SAVE_VERSION := 1
const MAX_SLOT_NAME_LEN := 64

static func is_valid_slot_name(slot_name: String) -> bool:
	if slot_name.is_empty() or slot_name.length() > MAX_SLOT_NAME_LEN:
		return false
	for i in range(slot_name.length()):
		var c := slot_name.unicode_at(i)
		var is_alnum := (c >= 48 and c <= 57) or (c >= 65 and c <= 90) or (c >= 97 and c <= 122)
		if not (is_alnum or c == 95 or c == 45):
			return false
	return true

static func _slot_path(slot_name: String) -> String:
	return SAVE_DIR.path_join("%s.json" % slot_name)

static func _ensure_dir() -> void:
	DirAccess.make_dir_recursive_absolute(SAVE_DIR)

static func save_game(
	slot_name: String,
	world_data: WorldMapData,
	ship: ShipController,
	economy: EconomyManager,
	fog_img: Image,
	day_float: float,
	location_label: String
) -> Dictionary:
	if not is_valid_slot_name(slot_name):
		return {"ok": false, "msg": "Invalid save slot name."}
	_ensure_dir()
	var disc_ports: Array[String] = []
	for p in world_data.ports:
		if bool(p.get("discovered", false)):
			disc_ports.append(String(p["id"]))

	var fog_raw: PackedByteArray = fog_img.get_data()
	var fog_comp: PackedByteArray = fog_raw.compress(FileAccess.COMPRESSION_DEFLATE)
	var fog_b64: String = Marshalls.raw_to_base64(fog_comp)

	var payload := {
		"version": SAVE_VERSION,
		"saved_at": Time.get_datetime_string_from_system(false, true),
		"meta": {
			"captain_name": String(economy.get_captain().get("name", "Captain")),
			"ship_name": String(ship.get_current_ship().get("name", "Ship")),
			"location": location_label,
			"day": int(floor(day_float)),
			"silver": ship.silver,
			"ports": disc_ports.size(),
			"wonders": economy.get_discovered_wonders_count(),
		},
		"day_float": day_float,
		"ship": {
			"ship_idx": ship.current_ship_idx,
			"pos_x": ship.position.x,
			"pos_y": ship.position.y,
			"heading": ship.heading,
			"anchored": ship.anchored,
			"food_days": ship.food_days,
			"water_days": ship.water_days,
			"hull_hp": ship.hull_hp,
			"crew": ship.crew,
			"morale": ship.morale,
			"silver": ship.silver,
			"half_rations": ship.half_rations,
		},
		"discovered_ports": disc_ports,
		"economy": economy.to_dict(),
		"fog_deflate_b64": fog_b64,
		"fog_raw_len": fog_raw.size(),
	}

	var json_str := JSON.stringify(payload)
	var final_path := _slot_path(slot_name)
	var tmp_path := final_path + ".tmp"
	var bak_path := final_path + ".bak"

	var f := FileAccess.open(tmp_path, FileAccess.WRITE)
	if f == null:
		return {"ok": false, "msg": "Could not open save file for writing."}
	f.store_string(json_str)
	f.flush()
	f.close()

	# Rotate previous valid save into .bak before replacing
	if FileAccess.file_exists(final_path):
		var old_bytes := FileAccess.get_file_as_bytes(final_path)
		var bf := FileAccess.open(bak_path, FileAccess.WRITE)
		if bf != null:
			bf.store_buffer(old_bytes)
			bf.flush()
			bf.close()

	var abs_tmp := ProjectSettings.globalize_path(tmp_path)
	var abs_final := ProjectSettings.globalize_path(final_path)
	var err := DirAccess.rename_absolute(abs_tmp, abs_final)
	if err != OK:
		# Direct write fallback if cross-volume rename fails
		var df := FileAccess.open(final_path, FileAccess.WRITE)
		if df == null:
			return {"ok": false, "msg": "Failed to commit save file."}
		df.store_string(json_str)
		df.flush()
		df.close()
		if FileAccess.file_exists(tmp_path):
			DirAccess.remove_absolute(abs_tmp)
	return {"ok": true, "msg": "Voyage saved to %s." % slot_name.replace("_", " ").capitalize()}

static func load_raw_slot(slot_name: String) -> Dictionary:
	if not is_valid_slot_name(slot_name):
		return {}
	var primary := _slot_path(slot_name)
	var bak := primary + ".bak"
	for path in [primary, bak]:
		if not FileAccess.file_exists(path):
			continue
		var txt := FileAccess.get_file_as_string(path)
		# Parse silently (not JSON.parse_string): a torn or corrupt primary file
		# is an expected condition we recover from via the rotated .bak copy.
		var json := JSON.new()
		if json.parse(txt) != OK:
			continue
		var parsed: Variant = json.data
		if typeof(parsed) == TYPE_DICTIONARY:
			var pdict := Dictionary(parsed)
			if typeof(pdict.get("ship", null)) == TYPE_DICTIONARY:
				return pdict
	return {}

static func get_slot_summary(slot_name: String) -> Dictionary:
	var data := load_raw_slot(slot_name)
	if data.is_empty():
		return {"exists": false, "slot": slot_name}
	var raw_meta: Variant = data.get("meta", {})
	var meta: Dictionary = Dictionary(raw_meta) if typeof(raw_meta) == TYPE_DICTIONARY else {}
	return {
		"exists": true,
		"slot": slot_name,
		"saved_at": String(data.get("saved_at", "")),
		"captain_name": String(meta.get("captain_name", "Captain")),
		"ship_name": String(meta.get("ship_name", "Vessel")),
		"location": String(meta.get("location", "Open Sea")),
		"day": int(meta.get("day", 1)),
		"silver": int(meta.get("silver", 0)),
		"ports": int(meta.get("ports", 1)),
		"wonders": int(meta.get("wonders", 0)),
	}

static func apply_loaded_save(
	data: Dictionary,
	world_data: WorldMapData,
	ship: ShipController,
	economy: EconomyManager,
	fog_img: Image,
	fog_tex: ImageTexture
) -> float:
	var raw_econ: Variant = data.get("economy", {})
	economy.from_dict(Dictionary(raw_econ) if typeof(raw_econ) == TYPE_DICTIONARY else {})
	var raw_ship: Variant = data.get("ship", {})
	var sdata: Dictionary = Dictionary(raw_ship) if typeof(raw_ship) == TYPE_DICTIONARY else {}
	ship.set_ship_class(int(sdata.get("ship_idx", 2)))
	ship.apply_refits(economy)
	ship.position = Vector2(float(sdata.get("pos_x", ship.position.x)), float(sdata.get("pos_y", ship.position.y)))
	ship.heading = float(sdata.get("heading", 0.45))
	ship.velocity = Vector2.ZERO
	ship.clear_wake()
	ship.anchored = bool(sdata.get("anchored", false))
	ship.food_days = float(sdata.get("food_days", ship.max_supplies_days))
	ship.water_days = float(sdata.get("water_days", ship.max_supplies_days))
	ship.hull_hp = clampf(float(sdata.get("hull_hp", ship.hull_max)), 5.0, ship.hull_max)
	ship.crew = clampi(int(sdata.get("crew", ship.crew_max)), 4, ship.crew_max)
	ship.morale = clampf(float(sdata.get("morale", 100.0)), 0.0, 100.0)
	ship.silver = int(sdata.get("silver", 650))
	ship.half_rations = bool(sdata.get("half_rations", false))

	var raw_dports: Variant = data.get("discovered_ports", ["porto_novo"])
	var dports: Array = Array(raw_dports) if typeof(raw_dports) == TYPE_ARRAY else ["porto_novo"]
	for p in world_data.ports:
		p["discovered"] = dports.has(String(p["id"]))

	var expected_fog_len := WorldMapData.GRID_W * WorldMapData.GRID_H
	var raw_fog: Variant = data.get("fog_deflate_b64", "")
	var fog_b64: String = String(raw_fog) if typeof(raw_fog) == TYPE_STRING else ""
	var fog_len := int(data.get("fog_raw_len", expected_fog_len))
	if not fog_b64.is_empty() and fog_len == expected_fog_len and fog_b64.length() <= expected_fog_len * 2:
		var comp := Marshalls.base64_to_raw(fog_b64)
		if comp.size() > 0 and comp.size() <= expected_fog_len + 1024:
			var raw := comp.decompress(expected_fog_len, FileAccess.COMPRESSION_DEFLATE)
			if raw.size() == expected_fog_len:
				var loaded_img := Image.create_from_data(WorldMapData.GRID_W, WorldMapData.GRID_H, false, Image.FORMAT_R8, raw)
				fog_img.copy_from(loaded_img)
				fog_tex.update(fog_img)

	return float(data.get("day_float", 1.42))
