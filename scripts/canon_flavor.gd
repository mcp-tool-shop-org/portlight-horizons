class_name CanonFlavor
extends RefCounted

# Canon flavor text registry (data/canon_flavor.json): dockside arrival lines,
# regional tavern rumors, and named corsair parley/taunt/defeat lines.
# All lookups are deterministic (salt-indexed) and fail soft: a missing file,
# malformed JSON, or absent key simply returns "" so callers keep their
# existing fallback text and nothing can crash on reload.

const FLAVOR_PATH := "res://data/canon_flavor.json"

static var _data: Dictionary = {}
static var _loaded: bool = false

static func _get_data() -> Dictionary:
	if not _loaded:
		_loaded = true
		_data = {}
		if FileAccess.file_exists(FLAVOR_PATH):
			var parsed: Variant = JSON.parse_string(FileAccess.get_file_as_string(FLAVOR_PATH))
			if typeof(parsed) == TYPE_DICTIONARY:
				_data = parsed
	return _data

static func reload() -> void:
	_loaded = false

static func _section(section: String) -> Dictionary:
	var sec: Variant = _get_data().get(section, {})
	return sec if typeof(sec) == TYPE_DICTIONARY else {}

static func _lines(section: String, key: String) -> Array:
	var v: Variant = _section(section).get(key, [])
	return v if typeof(v) == TYPE_ARRAY else []

static func _pick(lines: Array, salt: int) -> String:
	if lines.is_empty():
		return ""
	return String(lines[posmod(salt, lines.size())])

static func arrival_line(port_id: String, salt: int = 0) -> String:
	return _pick(_lines("port_arrivals", port_id), hash(port_id) + salt)

static func regional_rumor(region: String, salt: int = 0) -> String:
	return _pick(_lines("regional_rumors", region), hash(region) + salt)

static func rumor_count(region: String) -> int:
	return _lines("regional_rumors", region).size()

static func arrival_count(port_id: String) -> int:
	return _lines("port_arrivals", port_id).size()

static func corsair_ids() -> Array:
	return _section("corsair_lines").keys()

static func _corsair_entry(corsair_id: String) -> Dictionary:
	var v: Variant = _section("corsair_lines").get(corsair_id, {})
	return v if typeof(v) == TYPE_DICTIONARY else {}

static func corsair_line(corsair_id: String, kind: String, salt: int = 0) -> String:
	var v: Variant = _corsair_entry(corsair_id).get(kind, [])
	var lines: Array = v if typeof(v) == TYPE_ARRAY else []
	return _pick(lines, hash(corsair_id + kind) + salt)

static func corsair_name(corsair_id: String) -> String:
	return String(_corsair_entry(corsair_id).get("name", ""))

static func corsair_id_for_vessel(vessel: Dictionary) -> String:
	var pid := String(vessel.get("portrait_id", ""))
	var cname := corsair_name(pid)
	if cname.is_empty():
		return ""
	var vname := String(vessel.get("name", ""))
	return pid if vname.begins_with(cname) else ""
