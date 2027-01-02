class_name EconomyManager
extends RefCounted

# Dynamic Age-of-Sail Trade Economy, Cargo Hold, Guild Contracts,
# 15 World Discoveries, Shipyard Remodeling, Captain/Mate Perks & Fame Tracks.

var world_data: WorldMapData
var goods_by_id: Dictionary = {}        # good_id -> Dictionary
var markets: Dictionary = {}            # port_id -> Dictionary (good_id -> slot dict)
var port_contracts: Dictionary = {}     # port_id -> Array[Dictionary]

# Player Cargo Hold (FIFO lots for exact cost-basis & anti-arbitrage protection)
# Each lot: {good_id, qty, acquired_port, acquired_day, unit_cost}
var cargo_lots: Array[Dictionary] = []

# Active Merchant Guild Delivery Contracts (up to 3 simultaneous)
var active_contracts: Array[Dictionary] = []
var completed_contracts: int = 0
# Keep only the newest fulfilled board per origin, at most four offers each.
var _fulfilled_boards: Dictionary = {}

# Captain & Recruited Tavern Mates (up to 3 officers)
var active_captain_id: String = "lorenzo_merchant"
var recruited_mates: Array[String] = [] # mate IDs

# Three New Horizons Fame Tracks
var trade_fame: int = 0
var discovery_fame: int = 0
var naval_fame: int = 0

# Shipyard Remodel Allocation (shifts total hull space between Cargo, Cabins/Supplies, and Cannons!)
# remodel_cargo_steps in [-2..+4] (+8 tons cargo per step, -3 supply days / -1 cannon trade-off)
var refit_cargo_steps: int = 0
var refit_cabins_steps: int = 0
var refit_guns_steps: int = 0

var _next_contract_uid: int = 1
var _rng := RandomNumberGenerator.new()

func setup(p_world: WorldMapData, captain_id: String = "lorenzo_merchant") -> void:
	world_data = p_world
	active_captain_id = captain_id
	_rng.seed = 152207
	goods_by_id.clear()
	for g in world_data.goods:
		goods_by_id[String(g["id"])] = g

	markets.clear()
	for p in world_data.ports:
		var pid: String = String(p["id"])
		var pmap: Dictionary = {}
		for slot_raw in p.get("market", []):
			var slot: Dictionary = {
				"good_id": String(slot_raw["good_id"]),
				"stock_current": int(slot_raw["stock_current"]),
				"stock_target": int(slot_raw["stock_target"]),
				"restock_rate": float(slot_raw["restock_rate"]),
				"local_affinity": float(slot_raw["local_affinity"]),
				"spread": float(slot_raw.get("spread", 0.15)),
				"flood_penalty": 0.0,
				"buy_price": 10,
				"sell_price": 8,
			}
			pmap[slot["good_id"]] = slot
		markets[pid] = pmap

	cargo_lots.clear()
	active_contracts.clear()
	_fulfilled_boards.clear()
	recruited_mates.clear()
	port_contracts.clear()
	trade_fame = 0
	discovery_fame = 0
	naval_fame = 0
	completed_contracts = 0
	refit_cargo_steps = 0
	refit_cabins_steps = 0
	refit_guns_steps = 0
	recalculate_all_prices()

# --- Captain & Mate Bonuses ---
func get_captain() -> Dictionary:
	for c in world_data.captains:
		if String(c["id"]) == active_captain_id:
			return c
	if not world_data.captains.is_empty():
		return world_data.captains[0]
	return {"id": "lorenzo_merchant", "name": "Lorenzo Conti", "title": "The Guild Merchant", "sell_bonus": 0.10, "buy_discount": 0.05}

func get_mate_by_id(mate_id: String) -> Dictionary:
	for m in world_data.mates:
		if String(m["id"]) == mate_id:
			return m
	return {}

func get_sell_price_mult() -> float:
	var m := 1.0 + float(get_captain().get("sell_bonus", 0.0))
	for mid in recruited_mates:
		m += float(get_mate_by_id(mid).get("sell_bonus", 0.0))
	return m

func get_buy_price_mult() -> float:
	var disc := float(get_captain().get("buy_discount", 0.0))
	return maxf(0.75, 1.0 - disc)

func get_speed_bonus() -> float:
	var b := 0.0
	for mid in recruited_mates:
		b += float(get_mate_by_id(mid).get("speed_bonus", 0.0))
	return b

func get_lookout_mult() -> float:
	var m := float(get_captain().get("lookout_mult", 1.0))
	for mid in recruited_mates:
		m += float(get_mate_by_id(mid).get("lookout_bonus", 0.0))
	return m

func get_discovery_reward_mult() -> float:
	return float(get_captain().get("discovery_mult", 1.0))

func get_combat_mult() -> float:
	var m := float(get_captain().get("combat_mult", 1.0))
	for mid in recruited_mates:
		m += float(get_mate_by_id(mid).get("combat_bonus", 0.0))
	return m

func get_storm_resist_bonus() -> float:
	var r := 0.0
	for mid in recruited_mates:
		r += float(get_mate_by_id(mid).get("storm_resist", 0.0))
	return r

func get_morale_stability() -> float:
	var s := float(get_captain().get("morale_stability", 1.0))
	for mid in recruited_mates:
		s += float(get_mate_by_id(mid).get("morale_bonus", 0.0))
	return s

func get_pirate_spot_mult() -> float:
	var m := float(get_captain().get("pirate_stealth", 1.0))
	for mid in recruited_mates:
		m -= float(get_mate_by_id(mid).get("stealth_bonus", 0.0))
	return clampf(m, 0.45, 1.15)

func get_total_daily_wages(ship: ShipController) -> int:
	var sdef := ship.get_current_ship()
	var base_wage := int(sdef.get("daily_wage", 2))
	var crew_wages := int(ceil(float(ship.crew) * 0.25)) + base_wage
	var mate_wages := 0
	for mid in recruited_mates:
		mate_wages += int(get_mate_by_id(mid).get("daily_wage", 4))
	return crew_wages + mate_wages

# --- Ship Capacity & Remodeling (Cargo / Cabins / Cannons) ---
func get_effective_cargo_cap(ship_def: Dictionary) -> float:
	var base_cap := float(ship_def.get("cargo_cap", 80))
	return maxf(16.0, base_cap + float(refit_cargo_steps) * 10.0 - float(refit_cabins_steps) * 6.0 - float(refit_guns_steps) * 8.0)

func get_effective_supplies_days(ship_def: Dictionary) -> float:
	var base_sup := float(ship_def.get("max_supplies_days", 26.0))
	return maxf(10.0, base_sup + float(refit_cabins_steps) * 5.0 - float(refit_cargo_steps) * 2.5)

func get_effective_cannons(ship_def: Dictionary) -> int:
	var base_guns := int(ship_def.get("cannons", 6))
	return maxi(0, base_guns + refit_guns_steps * 2 - maxi(0, refit_cargo_steps - 1))

func reset_refits() -> void:
	refit_cargo_steps = 0
	refit_cabins_steps = 0
	refit_guns_steps = 0

func can_reset_refits(ship_def: Dictionary) -> bool:
	var base_cap := maxf(16.0, float(ship_def.get("cargo_cap", 80)))
	return get_cargo_used_tons() <= base_cap + 0.001

func try_reset_refits(ship_def: Dictionary) -> bool:
	if not can_reset_refits(ship_def):
		return false
	reset_refits()
	return true

func get_cargo_used_tons() -> float:
	var tons := 0.0
	for lot in cargo_lots:
		var gid: String = String(lot["good_id"])
		var w := float(goods_by_id.get(gid, {}).get("weight_per_unit", 1.0))
		tons += float(int(lot["qty"])) * w
	return tons

func get_cargo_qty(good_id: String) -> int:
	var total := 0
	for lot in cargo_lots:
		if String(lot["good_id"]) == good_id:
			total += int(lot["qty"])
	return total

func get_cargo_avg_cost(good_id: String) -> int:
	var total_qty := 0
	var total_cost := 0.0
	for lot in cargo_lots:
		if String(lot["good_id"]) == good_id:
			var q := int(lot["qty"])
			total_qty += q
			total_cost += float(q) * float(lot.get("unit_cost", 0.0))
	if total_qty <= 0:
		return 0
	return int(round(total_cost / float(total_qty)))

# --- Exact Fair Unit-by-Unit Market Pricing (mirrors portlight-sim/src/economy.rs) ---
func _slot_buy_price(slot: Dictionary, base_price: int, stock: int, cap_scarcity: bool) -> int:
	var target := float(maxi(1, int(slot["stock_target"])))
	var scarcity := target / float(maxi(1, stock))
	if cap_scarcity and stock <= 0:
		scarcity = minf(scarcity, 3.5)
	var affinity := maxf(0.1, float(slot["local_affinity"]))
	var raw := float(base_price) * scarcity / affinity
	var spread := float(slot.get("spread", 0.15))
	return maxi(1, int(round(raw * (1.0 + spread * 0.5) * get_buy_price_mult())))

func _slot_sell_price(slot: Dictionary, base_price: int, stock: int, flood_penalty: float, cap_scarcity: bool) -> int:
	var target := float(maxi(1, int(slot["stock_target"])))
	var scarcity := target / float(maxi(1, stock))
	if cap_scarcity and stock <= 0:
		scarcity = minf(scarcity, 3.5)
	var affinity := maxf(0.1, float(slot["local_affinity"]))
	var raw := float(base_price) * scarcity / affinity
	var spread := float(slot.get("spread", 0.15))
	var flood_mult := 1.0 - clampf(flood_penalty, 0.0, 1.0) * 0.5
	return maxi(1, int(round(raw * (1.0 - spread * 0.5) * flood_mult * get_sell_price_mult())))

func recalculate_all_prices() -> void:
	for pid in markets.keys():
		recalculate_port_prices(String(pid))

func recalculate_port_prices(port_id: String) -> void:
	var pmap: Dictionary = markets.get(port_id, {})
	for gid in pmap.keys():
		var slot: Dictionary = pmap[gid]
		var g: Dictionary = goods_by_id.get(gid, {})
		if g.is_empty():
			continue
		var bp := int(g["base_price"])
		var buy_p := _slot_buy_price(slot, bp, int(slot["stock_current"]), false)
		var sell_p := _slot_sell_price(slot, bp, int(slot["stock_current"]), float(slot["flood_penalty"]), false)
		slot["buy_price"] = buy_p
		slot["sell_price"] = mini(sell_p, maxi(1, buy_p - 1))

func _get_or_virtual_slot(port_id: String, good_id: String) -> Dictionary:
	var pmap: Dictionary = markets.get(port_id, {})
	if pmap.has(good_id):
		return pmap[good_id]
	# Port doesn't stock this foreign good locally -> players can still sell it at fair non-local demand!
	return {
		"good_id": good_id,
		"stock_current": 6,
		"stock_target": 8,
		"restock_rate": 1.0,
		"local_affinity": 0.78,
		"spread": 0.18,
		"flood_penalty": 0.0,
		"buy_price": 0,
		"sell_price": _slot_sell_price({"stock_target": 8, "local_affinity": 0.78, "spread": 0.18}, int(goods_by_id.get(good_id, {}).get("base_price", 20)), 6, 0.0, true),
		"virtual": true,
	}

func quote_buy(port_id: String, good_id: String, qty: int) -> Dictionary:
	if qty <= 0:
		return {"ok": false, "total": 0, "avg": 0}
	var pmap: Dictionary = markets.get(port_id, {})
	if not pmap.has(good_id):
		return {"ok": false, "total": 0, "avg": 0}
	var slot: Dictionary = pmap[good_id]
	var stock := int(slot["stock_current"])
	if qty > stock:
		return {"ok": false, "total": 0, "avg": 0}
	var bp := int(goods_by_id[good_id]["base_price"])
	var base_unit := maxi(1, int(slot["buy_price"]))
	var total := 0
	for u in range(qty):
		var unit := base_unit
		if u >= 5:
			var stepped := maxi(0, stock - int(u / 5))
			unit = maxi(base_unit, _slot_buy_price(slot, bp, stepped, true))
		total += unit
	return {"ok": true, "total": total, "avg": maxi(1, int(round(float(total) / float(qty))))}

func quote_sell(port_id: String, good_id: String, qty: int, current_day: int) -> Dictionary:
	if qty <= 0 or get_cargo_qty(good_id) < qty:
		return {"ok": false, "total": 0, "avg": 0}
	var slot := _get_or_virtual_slot(port_id, good_id)
	var bp := int(goods_by_id[good_id]["base_price"])
	var target := float(maxi(1, int(slot["stock_target"])))
	var cur_stock := int(slot["stock_current"])
	var cur_flood := float(slot["flood_penalty"])
	var base_sell := maxi(1, int(slot["sell_price"]))

	# Walk FIFO cargo slices to prevent same-port buy-back arbitrage within 3 days
	var remaining := qty
	var u_idx := 0
	var total := 0
	for lot in cargo_lots:
		if remaining <= 0:
			break
		if String(lot["good_id"]) != good_id:
			continue
		var take := mini(remaining, int(lot["qty"]))
		var same_port := (String(lot["acquired_port"]) == port_id) and ((current_day - int(lot["acquired_day"])) <= 3)
		# Floor (never round) the per-unit cap: rounding a .5 cost basis up would
		# let a same-port dock flip sell for more than it was bought for.
		var cap_cost := int(floor(float(lot["unit_cost"])))
		for _i in range(take):
			var unit := base_sell
			if u_idx >= 5:
				var sim_stock := cur_stock + int(u_idx / 5)
				var sim_flood := minf(1.0, cur_flood + (float(u_idx) / 5.0) / target * 0.3)
				unit = mini(base_sell, _slot_sell_price(slot, bp, sim_stock, sim_flood, true))
			if same_port and unit > cap_cost:
				unit = maxi(1, cap_cost)
			total += unit
			u_idx += 1
		remaining -= take
	return {"ok": true, "total": total, "avg": maxi(1, int(round(float(total) / float(qty))))}

func execute_buy(port_id: String, good_id: String, qty: int, ship: ShipController, current_day: int) -> Dictionary:
	var q := quote_buy(port_id, good_id, qty)
	if not bool(q["ok"]):
		return {"ok": false, "msg": "Insufficient port stock."}
	var w := float(goods_by_id[good_id]["weight_per_unit"])
	var cap := get_effective_cargo_cap(ship.get_current_ship())
	if get_cargo_used_tons() + float(qty) * w > cap + 0.001:
		return {"ok": false, "msg": "Cargo hold full!"}
	var total := int(q["total"])
	if ship.silver < total:
		return {"ok": false, "msg": "Need %d silver." % total}
	ship.silver -= total
	var slot: Dictionary = markets[port_id][good_id]
	slot["stock_current"] = maxi(0, int(slot["stock_current"]) - qty)
	cargo_lots.append({
		"good_id": good_id,
		"qty": qty,
		"acquired_port": port_id,
		"acquired_day": current_day,
		"unit_cost": float(total) / float(qty),
	})
	recalculate_port_prices(port_id)
	return {"ok": true, "msg": "Bought %dx %s for %d silver." % [qty, String(goods_by_id[good_id]["name"]), total], "total": total}

func execute_sell(port_id: String, good_id: String, qty: int, ship: ShipController, current_day: int) -> Dictionary:
	var q := quote_sell(port_id, good_id, qty, current_day)
	if not bool(q["ok"]):
		return {"ok": false, "msg": "Not enough cargo to sell."}
	var total := int(q["total"])
	var cost_basis := 0.0
	var remaining := qty
	var kept: Array[Dictionary] = []
	for lot in cargo_lots:
		if remaining > 0 and String(lot["good_id"]) == good_id:
			var lq := int(lot["qty"])
			var take := mini(remaining, lq)
			cost_basis += float(take) * float(lot["unit_cost"])
			remaining -= take
			if lq > take:
				var rem_lot := lot.duplicate()
				rem_lot["qty"] = lq - take
				kept.append(rem_lot)
		else:
			kept.append(lot)
	cargo_lots = kept
	ship.silver += total

	var pmap: Dictionary = markets.get(port_id, {})
	if pmap.has(good_id):
		var slot: Dictionary = pmap[good_id]
		var target := float(maxi(1, int(slot["stock_target"])))
		slot["stock_current"] = int(slot["stock_current"]) + qty
		slot["flood_penalty"] = minf(1.0, float(slot["flood_penalty"]) + (float(qty) / target) * 0.32)
		recalculate_port_prices(port_id)

	var profit := total - int(round(cost_basis))
	if profit > 0:
		trade_fame += maxi(1, int(profit / 25))
	var profit_str := (" (+%d profit!)" % profit) if profit > 0 else ""
	return {"ok": true, "msg": "Sold %dx %s for %d silver%s" % [qty, String(goods_by_id[good_id]["name"]), total, profit_str], "total": total, "profit": profit}

func tick_daily_markets(current_day: int) -> Array[String]:
	var alerts: Array[String] = []
	for pid in markets.keys():
		var pmap: Dictionary = markets[pid]
		for gid in pmap.keys():
			var slot: Dictionary = pmap[gid]
			var target := int(slot["stock_target"])
			var cur := int(slot["stock_current"])
			var diff := target - cur
			var rate := float(slot["restock_rate"])
			if diff != 0:
				if absf(float(diff)) > rate:
					var pull := rate * (1.0 + absf(float(diff)) / float(maxi(1, target)) * 0.5)
					if diff < 0:
						pull = -pull * 0.5
					slot["stock_current"] = maxi(0, cur + int(round(pull)))
				else:
					slot["stock_current"] = target
			if float(slot["flood_penalty"]) > 0.0:
				slot["flood_penalty"] = maxf(0.0, float(slot["flood_penalty"]) - 0.05)
			if _rng.randf() < 0.07:
				var shock := _rng.randi_range(-3, 3)
				slot["stock_current"] = maxi(0, int(slot["stock_current"]) + shock)
		recalculate_port_prices(String(pid))

	# Expire overdue contracts
	var still_active: Array[Dictionary] = []
	for c in active_contracts:
		if current_day > int(c["deadline_day"]):
			alerts.append("Contract expired: %s" % String(c["title"]))
		else:
			still_active.append(c)
	active_contracts = still_active
	return alerts

# --- Merchant Guild Contracts ---
func get_available_contracts(port_id: String, current_day: int) -> Array[Dictionary]:
	if port_contracts.has(port_id):
		var cached: Dictionary = port_contracts[port_id]
		if int(current_day / 6) == int(int(cached["day"]) / 6):
			var arr: Array[Dictionary] = []
			for c in cached["list"]:
				if not _contract_taken(c):
					arr.append(c)
			return arr
	var generated := _generate_port_contracts(port_id, current_day)
	port_contracts[port_id] = {"day": current_day, "list": generated}
	var out: Array[Dictionary] = []
	for c in generated:
		if not _contract_taken(c):
			out.append(c)
	return out

func _contract_window(c: Dictionary) -> int:
	# The offer day survives JSON reloads, including on older active contracts.
	return int((int(c["deadline_day"]) - int(c["days_allowed"])) / 6)

func _contract_terms(c: Dictionary) -> String:
	# UIDs and absolute deadlines change when the board is regenerated.
	return JSON.stringify([String(c["dest_port_id"]), String(c["good_id"]), int(c["qty"]), int(c.get("reward", 0))])

func _remember_fulfilled(c: Dictionary) -> void:
	var origin := String(c["origin_port_id"])
	var window := _contract_window(c)
	var board: Dictionary = _fulfilled_boards.get(origin, {})
	var previous := int(board.get("window", -1))
	if previous > window:
		return # Delivering an older contract must not reset a newer board.
	if previous < window:
		board = {"window": window, "terms": {}}
		_fulfilled_boards[origin] = board
	board["terms"][_contract_terms(c)] = true

func _contract_taken(c: Dictionary) -> bool:
	var origin := String(c["origin_port_id"])
	var terms := _contract_terms(c)
	var board: Dictionary = _fulfilled_boards.get(origin, {})
	if int(board.get("window", -1)) == _contract_window(c) and board.get("terms", {}).has(terms):
		return true
	for a in active_contracts:
		if String(a["origin_port_id"]) == origin and _contract_terms(a) == terms:
			return true
	return false

func _generate_port_contracts(port_id: String, current_day: int) -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	var origin_port := world_data.get_port_by_id(port_id)
	var origin_pos: Vector2 = origin_port.get("town_pos", Vector2.ZERO)
	var c_rng := RandomNumberGenerator.new()
	c_rng.seed = hash(port_id) ^ (int(current_day / 6) * 7919)

	var templates := world_data.contracts
	if templates.is_empty():
		return out

	for _k in range(4):
		var tmpl: Dictionary = templates[c_rng.randi() % templates.size()]
		var pool: Array = tmpl.get("goods_pool", ["grain"])
		var gid: String = String(pool[c_rng.randi() % pool.size()])
		if not goods_by_id.has(gid):
			gid = "grain"

		# Pick a destination port (prefer target regions, never same port)
		var dest_regions: Array = tmpl.get("destination_regions", [])
		var candidates: Array[Dictionary] = []
		for p in world_data.ports:
			if String(p["id"]) == port_id:
				continue
			if dest_regions.is_empty() or dest_regions.has(String(p["region"])):
				candidates.append(p)
		if candidates.is_empty():
			for p in world_data.ports:
				if String(p["id"]) != port_id:
					candidates.append(p)
		var dest: Dictionary = candidates[c_rng.randi() % candidates.size()]
		var dist := origin_pos.distance_to(dest["town_pos"])
		var qty := c_rng.randi_range(int(tmpl.get("quantity_min", 6)), int(tmpl.get("quantity_max", 16)))
		var g_bp := int(goods_by_id[gid]["base_price"])
		var dist_mult := clampf(dist / 5200.0, 0.75, 2.2)
		var total_reward := int(round(float(qty) * float(g_bp) * (1.28 + 0.35 * dist_mult))) + int(tmpl.get("bonus_reward", 40))
		var days_allowed := maxi(16, int(round(dist / 360.0)) + 14)

		var gname: String = String(goods_by_id[gid]["name"])
		var title := String(tmpl.get("title_pattern", "Deliver to {destination}"))
		title = title.replace("{destination}", String(dest["name"])).replace("{good}", gname).replace("{origin}", String(origin_port.get("name", ""))).replace("{source}", String(origin_port.get("name", "")))
		out.append({
			"uid": _next_contract_uid,
			"title": title,
			"good_id": gid,
			"good_name": String(goods_by_id[gid]["name"]),
			"qty": qty,
			"origin_port_id": port_id,
			"dest_port_id": String(dest["id"]),
			"dest_port_name": String(dest["name"]),
			"dest_region": String(dest["region"]),
			"reward": total_reward,
			"fame": maxi(12, int(total_reward / 35)),
			"deadline_day": current_day + days_allowed,
			"days_allowed": days_allowed,
			"flavor": String(tmpl.get("cultural_flavor", tmpl.get("description", ""))),
		})
		_next_contract_uid += 1
	return out

func accept_contract(port_id: String, contract_uid: int) -> Dictionary:
	if active_contracts.size() >= 3:
		return {"ok": false, "msg": "You already hold 3 active Guild contracts!"}
	var entry: Dictionary = port_contracts.get(port_id, {})
	var lst: Array = entry.get("list", [])
	for i in range(lst.size()):
		if int(lst[i]["uid"]) == contract_uid and not _contract_taken(lst[i]):
			var c: Dictionary = lst[i].duplicate(true)
			active_contracts.append(c)
			lst.remove_at(i)
			return {"ok": true, "msg": "Accepted Guild Contract: %s (%dx %s -> %s)" % [c["title"], int(c["qty"]), c["good_name"], c["dest_port_name"]]}
	return {"ok": false, "msg": "Contract no longer available."}

func turn_in_contract(port_id: String, contract_uid: int, ship: ShipController) -> Dictionary:
	for i in range(active_contracts.size()):
		var c: Dictionary = active_contracts[i]
		if int(c["uid"]) != contract_uid:
			continue
		if String(c["dest_port_id"]) != port_id:
			return {"ok": false, "msg": "Must be delivered at %s!" % String(c["dest_port_name"])}
		var gid: String = String(c["good_id"])
		var need := int(c["qty"])
		if get_cargo_qty(gid) < need:
			return {"ok": false, "msg": "Need %dx %s in your cargo hold (have %d)." % [need, String(c["good_name"]), get_cargo_qty(gid)]}
		# Consume cargo FIFO
		var rem := need
		var kept: Array[Dictionary] = []
		for lot in cargo_lots:
			if rem > 0 and String(lot["good_id"]) == gid:
				var lq := int(lot["qty"])
				var take := mini(rem, lq)
				rem -= take
				if lq > take:
					var nl := lot.duplicate()
					nl["qty"] = lq - take
					kept.append(nl)
			else:
				kept.append(lot)
		cargo_lots = kept
		var rew := int(c["reward"])
		var fm := int(c["fame"])
		ship.silver += rew
		trade_fame += fm
		completed_contracts += 1
		_remember_fulfilled(c)
		active_contracts.remove_at(i)
		return {"ok": true, "msg": "Contract fulfilled! Paid %d silver (+%d Trade Fame)." % [rew, fm]}
	return {"ok": false, "msg": "Contract not found."}

# --- 15 World Discoveries & Spyglass ---
func get_discovered_wonders_count() -> int:
	var n := 0
	for d in world_data.discoveries:
		if bool(d.get("discovered", false)):
			n += 1
	return n

func get_unreported_wonders() -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	for d in world_data.discoveries:
		if bool(d.get("discovered", false)) and not bool(d.get("reported", false)):
			out.append(d)
	return out

func report_all_discoveries(ship: ShipController) -> Dictionary:
	var unrep := get_unreported_wonders()
	if unrep.is_empty():
		return {"ok": false, "msg": "No new discoveries to report."}
	var total_silver := 0
	var total_fame := 0
	var mult := get_discovery_reward_mult()
	for d in unrep:
		d["reported"] = true
		total_silver += int(round(float(int(d["reward_silver"])) * mult))
		total_fame += int(d["fame"])
	ship.silver += total_silver
	discovery_fame += total_fame
	return {
		"ok": true,
		"count": unrep.size(),
		"silver": total_silver,
		"fame": total_fame,
		"msg": "Reported %d wonder%s to the Guild! Earned %d silver (+%d Discovery Fame)!" % [
			unrep.size(), "" if unrep.size() == 1 else "s", total_silver, total_fame
		],
	}

func spyglass_scan(ship_pos: Vector2) -> Dictionary:
	# 1. Check if within immediate charting range (620 px) of an uncharted wonder!
	for d in world_data.discoveries:
		if bool(d.get("discovered", false)):
			continue
		var dist := ship_pos.distance_to(d["world_pos"])
		if dist <= 640.0 * get_lookout_mult():
			d["discovered"] = true
			discovery_fame += int(d["fame"]) / 2
			return {"charted": true, "discovery": d, "bearing": (Vector2(d["world_pos"]) - ship_pos).angle(), "dist": dist}
	# 2. Otherwise return bearing & distance hint to the nearest uncharted wonder within 5500 px!
	var best: Dictionary = {}
	var best_d := 5800.0 * get_lookout_mult()
	for d in world_data.discoveries:
		if bool(d.get("discovered", false)):
			continue
		var dist := ship_pos.distance_to(d["world_pos"])
		if dist < best_d:
			best_d = dist
			best = d
	if not best.is_empty():
		var ang := (Vector2(best["world_pos"]) - ship_pos).angle()
		return {"charted": false, "hint": true, "discovery": best, "bearing": ang, "dist": best_d}
	return {"charted": false, "hint": false}

# --- Tavern Rumors & Mate Recruitment ---
func get_tavern_mates_for_port(port: Dictionary) -> Array[Dictionary]:
	var reg: String = String(port.get("region", ""))
	var out: Array[Dictionary] = []
	for m in world_data.mates:
		var mid: String = String(m["id"])
		if recruited_mates.has(mid):
			continue
		var regs: Array = m.get("regions", [])
		if regs.has(reg):
			out.append(m)
	return out

func recruit_mate(mate_id: String, ship: ShipController) -> Dictionary:
	if recruited_mates.has(mate_id):
		return {"ok": false, "msg": "Already serving aboard your vessel."}
	if recruited_mates.size() >= 3:
		return {"ok": false, "msg": "Officer quarters full (max 3 specialist mates)."}
	var m := get_mate_by_id(mate_id)
	if m.is_empty():
		return {"ok": false, "msg": "Officer not found."}
	var cost := int(m["hire_cost"])
	if ship.silver < cost:
		return {"ok": false, "msg": "Need %d silver signing bonus." % cost}
	ship.silver -= cost
	recruited_mates.append(mate_id)
	return {"ok": true, "msg": "%s (%s) signed aboard!" % [String(m["name"]), String(m["role"])]}

func dismiss_mate(mate_id: String) -> Dictionary:
	if not recruited_mates.has(mate_id):
		return {"ok": false, "msg": "That officer is not serving aboard."}
	var m := get_mate_by_id(mate_id)
	recruited_mates.erase(mate_id)
	return {"ok": true, "msg": "%s paid off and went ashore. The berth is free again." % String(m.get("name", mate_id))}

func build_live_tavern_rumor(port: Dictionary) -> String:
	var pid: String = String(port["id"])
	var ppos: Vector2 = port["town_pos"]
	var pmap: Dictionary = markets.get(pid, {})
	# Compute genuine highest-margin live trade route from THIS port right now!
	var best_profit := 0
	var best_line := ""
	for gid in pmap.keys():
		var slot: Dictionary = pmap[gid]
		if int(slot["stock_current"]) < 3:
			continue
		var buy_p := int(slot["buy_price"])
		for other in world_data.ports:
			var opid: String = String(other["id"])
			if opid == pid:
				continue
			var omap: Dictionary = markets.get(opid, {})
			if not omap.has(gid):
				continue
			var sell_p := int(omap[gid]["sell_price"])
			var margin := sell_p - buy_p
			if margin > best_profit:
				best_profit = margin
				best_line = "Sailors whisper %s buys here at %ds and sells in %s (%s) for %ds (+%ds/ton)!" % [
					String(goods_by_id[gid]["name"]), buy_p, String(other["name"]), String(other["region"]), sell_p, margin
				]

	# Also include nearest uncharted discovery direction 40% of the time if available
	var nearest_w: Dictionary = {}
	var nearest_wd := 1e12
	for d in world_data.discoveries:
		if bool(d.get("discovered", false)):
			continue
		var dd := ppos.distance_to(d["world_pos"])
		if dd < nearest_wd:
			nearest_wd = dd
			nearest_w = d
	if not nearest_w.is_empty():
		var dir_ang := (Vector2(nearest_w["world_pos"]) - ppos).angle()
		var compass := SeaHud.angle_to_compass(dir_ang)
		var wonder_hint := "Old chart rumor: an uncharted marvel lies %s of here in %s (use [Q] Spyglass near coastlines!)." % [compass, String(nearest_w["region"])]
		if best_line.is_empty():
			return wonder_hint
		return best_line + "\n" + wonder_hint
	return best_line if not best_line.is_empty() else "Quiet evening at the quay — steady trade winds reported along the coast."

func get_rank_title() -> String:
	var total := trade_fame + discovery_fame + naval_fame
	if total >= 1200:
		return "Grand Admiral of the Salt Road"
	if total >= 700:
		return "Master Navigator"
	if total >= 350:
		return "Chartered Factor"
	if total >= 120:
		return "Seasoned Skipper"
	return "Apprentice Captain"

# --- Serialization for SaveManager ---
func to_dict() -> Dictionary:
	var m_out: Dictionary = {}
	for pid in markets.keys():
		var pmap: Dictionary = markets[pid]
		var slot_arr: Array[Dictionary] = []
		for gid in pmap.keys():
			var s: Dictionary = pmap[gid]
			slot_arr.append({
				"good_id": s["good_id"],
				"stock_current": int(s["stock_current"]),
				"flood_penalty": float(s["flood_penalty"]),
			})
		m_out[pid] = slot_arr
	var disc_ids: Array[String] = []
	var rep_ids: Array[String] = []
	for d in world_data.discoveries:
		if bool(d.get("discovered", false)):
			disc_ids.append(String(d["id"]))
		if bool(d.get("reported", false)):
			rep_ids.append(String(d["id"]))
	return {
		"captain_id": active_captain_id,
		"cargo_lots": cargo_lots.duplicate(true),
		"active_contracts": active_contracts.duplicate(true),
		"completed_contracts": completed_contracts,
		"fulfilled_boards": _fulfilled_boards.duplicate(true),
		"recruited_mates": recruited_mates.duplicate(),
		"trade_fame": trade_fame,
		"discovery_fame": discovery_fame,
		"naval_fame": naval_fame,
		"refit_cargo_steps": refit_cargo_steps,
		"refit_cabins_steps": refit_cabins_steps,
		"refit_guns_steps": refit_guns_steps,
		"next_contract_uid": _next_contract_uid,
		"markets": m_out,
		"discovered_wonders": disc_ids,
		"reported_wonders": rep_ids,
	}

func from_dict(d: Dictionary) -> void:
	active_captain_id = String(d.get("captain_id", "lorenzo_merchant"))
	cargo_lots.clear()
	var raw_lots: Variant = d.get("cargo_lots", [])
	if typeof(raw_lots) == TYPE_ARRAY:
		for lot in raw_lots:
			if typeof(lot) == TYPE_DICTIONARY and Dictionary(lot).has("good_id") and Dictionary(lot).has("qty"):
				cargo_lots.append(Dictionary(lot))
	active_contracts.clear()
	var raw_contracts: Variant = d.get("active_contracts", [])
	if typeof(raw_contracts) == TYPE_ARRAY:
		for c in raw_contracts:
			if typeof(c) == TYPE_DICTIONARY:
				active_contracts.append(Dictionary(c))
	completed_contracts = int(d.get("completed_contracts", 0))
	var raw_fulfilled: Variant = d.get("fulfilled_boards", {})
	_fulfilled_boards = Dictionary(raw_fulfilled).duplicate(true) if typeof(raw_fulfilled) == TYPE_DICTIONARY else {}
	recruited_mates.clear()
	var raw_mates: Variant = d.get("recruited_mates", [])
	if typeof(raw_mates) == TYPE_ARRAY:
		for mid in raw_mates:
			recruited_mates.append(String(mid))
	trade_fame = int(d.get("trade_fame", 0))
	discovery_fame = int(d.get("discovery_fame", 0))
	naval_fame = int(d.get("naval_fame", 0))
	refit_cargo_steps = int(d.get("refit_cargo_steps", 0))
	refit_cabins_steps = int(d.get("refit_cabins_steps", 0))
	refit_guns_steps = int(d.get("refit_guns_steps", 0))
	_next_contract_uid = int(d.get("next_contract_uid", 100))

	var raw_markets: Variant = d.get("markets", {})
	var m_in: Dictionary = Dictionary(raw_markets) if typeof(raw_markets) == TYPE_DICTIONARY else {}
	for pid in m_in.keys():
		if not markets.has(pid):
			continue
		var raw_slots: Variant = m_in[pid]
		if typeof(raw_slots) != TYPE_ARRAY:
			continue
		var pmap: Dictionary = markets[pid]
		for s in raw_slots:
			if typeof(s) != TYPE_DICTIONARY or not Dictionary(s).has("good_id"):
				continue
			var sdict: Dictionary = Dictionary(s)
			var gid: String = String(sdict["good_id"])
			if pmap.has(gid):
				pmap[gid]["stock_current"] = int(sdict.get("stock_current", pmap[gid]["stock_current"]))
				pmap[gid]["flood_penalty"] = float(sdict.get("flood_penalty", 0.0))

	var raw_disc: Variant = d.get("discovered_wonders", [])
	var disc_set: Array = Array(raw_disc) if typeof(raw_disc) == TYPE_ARRAY else []
	var raw_rep: Variant = d.get("reported_wonders", [])
	var rep_set: Array = Array(raw_rep) if typeof(raw_rep) == TYPE_ARRAY else []
	for w in world_data.discoveries:
		var wid: String = String(w["id"])
		w["discovered"] = disc_set.has(wid)
		w["reported"] = rep_set.has(wid)
	port_contracts.clear()
	recalculate_all_prices()
