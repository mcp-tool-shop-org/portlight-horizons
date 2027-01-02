class_name VerifySuite
extends RefCounted

# Expanded headless --verify-only gameplay checks (extends HORIZONS_VERIFY_M2).
# Pure-logic sweeps run on fresh EconomyManager instances and stub logic-only
# ShipControllers; the live PortTown / NavalDuel scene nodes are driven for the
# door-reachability, arrival-flavor, and duel state-machine checks. Prints one
# "VERIFY <check> ok|FAIL" diagnostic line per check; run_all() reports totals.

const CORSAIR_IDS := ["pirate_scarlet_ana", "pirate_sergeant_kruze", "pirate_typhoon_mei", "pirate_old_coral"]

static var _checks: int = 0
static var _fails: int = 0

static func run_all(world: WorldMapData, live_economy: EconomyManager, live_ship: ShipController, town: PortTown, duel: NavalDuel, fog_img: Image, main_sea: Node2D = null) -> Dictionary:
	_checks = 0
	_fails = 0
	_test_captains(world)
	_test_trade_invariants(world)
	_test_cargo_weight(world)
	_test_contracts(world)
	_test_fulfilled_contracts(world)
	_test_discoveries(world)
	_test_mates(world)
	_test_ship_survival(world)
	_test_save_roundtrip(world, live_economy, live_ship, fog_img)
	_test_flavor_coverage(world)
	_test_port_town(world, town)
	_test_naval_duel(duel, live_ship, live_economy)
	if main_sea != null:
		_test_new_voyage_reset(main_sea, world, live_economy, live_ship)
		_test_minimap_and_culling(main_sea, world, fog_img)
		_test_worldgen_and_harbour_reuse(main_sea, world, live_economy, live_ship)
	return {"ok": _fails == 0, "checks": _checks, "fails": _fails}

static func _check(check_name: String, cond: bool, detail: String = "") -> bool:
	_checks += 1
	var suffix := ("  [" + detail + "]") if not detail.is_empty() else ""
	if cond:
		print("VERIFY %s ok%s" % [check_name, suffix])
	else:
		_fails += 1
		print("VERIFY %s FAIL%s" % [check_name, suffix])
	return cond

static func _fresh_economy(world: WorldMapData, captain_id: String = "lorenzo_merchant") -> EconomyManager:
	var e := EconomyManager.new()
	e.setup(world, captain_id)
	return e

static func _stub_ship(world: WorldMapData, ship_idx: int, p_silver: int) -> ShipController:
	# Logic-only ShipController: stats wired by hand so setup()/set_ship_class()
	# (which drive sprites that only exist in the real scene) are never touched.
	var s := ShipController.new()
	s.ship_catalog = world.ships
	s.current_ship_idx = ship_idx
	var sdef: Dictionary = world.ships[ship_idx]
	s.silver = p_silver
	s.crew_max = int(sdef.get("crew_max", 24))
	s.crew = s.crew_max
	s.hull_max = float(sdef.get("hull_max", 100))
	s.hull_hp = s.hull_max
	s.max_supplies_days = float(sdef.get("max_supplies_days", 24.0))
	s.food_days = s.max_supplies_days
	s.water_days = s.max_supplies_days
	return s

# --- 1. All 6 captains initialize with valid home port, ship, silver & bonuses ---
static func _test_captains(world: WorldMapData) -> void:
	_check("captains_count", world.captains.size() == 6, "found=%d" % world.captains.size())
	for cap in world.captains:
		var cid: String = String(cap["id"])
		var home := world.get_port_by_id(String(cap.get("home_port", "")))
		var ship_ok := false
		for s in world.ships:
			if String(s["id"]) == String(cap.get("start_ship_id", "")):
				ship_ok = true
		var e := _fresh_economy(world, cid)
		var identity_ok := String(e.get_captain().get("id", "")) == cid
		var silver_ok := int(cap.get("start_silver", 0)) > 0
		var buy_m := e.get_buy_price_mult()
		var sell_m := e.get_sell_price_mult()
		var mults_ok := buy_m >= 0.75 and buy_m <= 1.0 and sell_m >= 1.0 and sell_m <= 1.5
		mults_ok = mults_ok and e.get_lookout_mult() > 0.0 and e.get_combat_mult() > 0.0
		mults_ok = mults_ok and e.get_discovery_reward_mult() > 0.0 and e.get_morale_stability() > 0.0
		var spot := e.get_pirate_spot_mult()
		mults_ok = mults_ok and spot >= 0.45 and spot <= 1.15
		_check("captain_%s" % cid, (not home.is_empty()) and ship_ok and identity_ok and silver_ok and mults_ok,
			"home=%s ship=%s silver=%d" % [String(cap.get("home_port", "?")), String(cap.get("start_ship_id", "?")), int(cap.get("start_silver", 0))])

# --- 2. 18 goods: unit-ladder monotonicity + zero same-port dock-flip profit ---
static func _test_trade_invariants(world: WorldMapData) -> void:
	for cap_id in ["lorenzo_merchant", "vasco_smuggler"]:
		var e := _fresh_economy(world, String(cap_id))
		var ship := _stub_ship(world, 3, 1000000)
		var goods_tested := 0
		var all_ok := true
		var detail := ""
		for g in world.goods:
			var gid: String = String(g["id"])
			var pid := ""
			var stock := 0
			for p in world.ports:
				var pmap: Dictionary = e.markets.get(String(p["id"]), {})
				if pmap.has(gid):
					var slot: Dictionary = pmap[gid]
					if int(slot["stock_current"]) >= 5 and (pid.is_empty() or int(slot["stock_current"]) > stock):
						pid = String(p["id"])
						stock = int(slot["stock_current"])
			if pid.is_empty():
				all_ok = false
				detail = "%s unstocked everywhere" % gid
				continue
			goods_tested += 1

			# Buy ladder: buying N can never be cheaper than N single units
			for q in [1, 2, 5, 7, 10]:
				var qq := int(q)
				if qq > stock:
					continue
				var unit1 := int(e.quote_buy(pid, gid, 1).get("total", 0))
				var qb := e.quote_buy(pid, gid, qq)
				if not bool(qb["ok"]) or int(qb["total"]) < qq * unit1 or unit1 <= 0:
					all_ok = false
					detail = "%s buy ladder q=%d (%d < %d*%d)" % [gid, qq, int(qb.get("total", -1)), qq, unit1]

			# Same-port same-day dock flip must never profit
			var fq := mini(7, stock)
			var s0 := ship.silver
			var br := e.execute_buy(pid, gid, fq, ship, 1)
			var sq := e.quote_sell(pid, gid, fq, 1)
			var sr := e.execute_sell(pid, gid, fq, ship, 1)
			if not (bool(br["ok"]) and bool(sq["ok"]) and bool(sr["ok"])):
				all_ok = false
				detail = "%s flip exec failed" % gid
			elif int(sq["total"]) != int(sr["total"]) or int(sr["total"]) > int(br["total"]) or ship.silver > s0:
				all_ok = false
				detail = "%s flip buy=%d sell=%d" % [gid, int(br.get("total", -1)), int(sr.get("total", -1))]

			# Sell ladder for a foreign-acquired lot: N units never beat N singles
			e.cargo_lots.append({"good_id": gid, "qty": 12, "acquired_port": "__far__", "acquired_day": -20, "unit_cost": 1.0})
			var sell1 := int(e.quote_sell(pid, gid, 1, 30).get("total", 0))
			var sellN := e.quote_sell(pid, gid, 10, 30)
			if not bool(sellN["ok"]) or int(sellN["total"]) > 10 * sell1 or sell1 <= 0:
				all_ok = false
				detail = "%s sell ladder (%d > 10*%d)" % [gid, int(sellN.get("total", -1)), sell1]
			e.cargo_lots.clear()
		ship.free()
		_check("trade_invariants_%s" % String(cap_id), all_ok and goods_tested == world.goods.size(),
			detail if not all_ok else "goods=%d" % goods_tested)

# --- 2b. Hold tonnage enforcement incl. fractional weights ---
static func _test_cargo_weight(world: WorldMapData) -> void:
	var e := _fresh_economy(world)
	var ship := _stub_ship(world, 3, 1000000)
	var cap := e.get_effective_cargo_cap(ship.get_current_ship())
	e.cargo_lots.append({"good_id": "grain", "qty": int(cap), "acquired_port": "__test__", "acquired_day": 0, "unit_cost": 1.0})
	var full_exact := absf(e.get_cargo_used_tons() - cap) < 0.001
	var deny_full := not bool(e.execute_buy("porto_novo", "grain", 1, ship, 1)["ok"])
	e.cargo_lots.clear()
	e.cargo_lots.append({"good_id": "grain", "qty": int(cap) - 1, "acquired_port": "__test__", "acquired_day": 0, "unit_cost": 1.0})
	# 1.5t black powder cannot squeeze into 1.0t of free hold...
	var deny_heavy := not bool(e.execute_buy("corsairs_rest", "black_powder", 1, ship, 1)["ok"])
	# ...but 2 x 0.5t pelts fit exactly
	var allow_fit := bool(e.execute_buy("corsairs_rest", "pelts", 2, ship, 1)["ok"])

	# Refit reset must be rejected when current cargo exceeds base ship cargo_cap
	var sdef := ship.get_current_ship()
	var base_cap := int(sdef.get("cargo_cap", 80))
	e.cargo_lots.clear()
	e.refit_cargo_steps = 2
	e.cargo_lots.append({"good_id": "grain", "qty": base_cap + 10, "acquired_port": "__test__", "acquired_day": 0, "unit_cost": 1.0})
	var reset_blocked := (not e.try_reset_refits(sdef)) and e.refit_cargo_steps == 2
	e.cargo_lots.clear()
	e.cargo_lots.append({"good_id": "grain", "qty": base_cap, "acquired_port": "__test__", "acquired_day": 0, "unit_cost": 1.0})
	var reset_allowed := e.try_reset_refits(sdef) and e.refit_cargo_steps == 0
	ship.free()
	_check("cargo_weight_enforcement", full_exact and deny_full and deny_heavy and allow_fit,
		"cap=%.0f denyFull=%s denyHeavy=%s allowHalfTon=%s" % [cap, str(deny_full), str(deny_heavy), str(allow_fit)])
	_check("refit_reset_cargo_guard", reset_blocked and reset_allowed,
		"blocked=%s allowed=%s" % [str(reset_blocked), str(reset_allowed)])

# --- 3. Contracts: generation, accept cap, delivery, expiry, no post-load dupes ---
static func _test_contracts(world: WorldMapData) -> void:
	var e := _fresh_economy(world)
	var ship := _stub_ship(world, 3, 50000)

	var gen_ok := true
	var gen_detail := ""
	for p in world.ports:
		var pid: String = String(p["id"])
		var avail := e.get_available_contracts(pid, 1)
		if avail.size() != 4:
			gen_ok = false
			gen_detail = "%s offered %d" % [pid, avail.size()]
			break
		for c in avail:
			if String(c["dest_port_id"]) == pid or int(c["qty"]) <= 0 or int(c["reward"]) <= 0 or int(c["deadline_day"]) <= 1:
				gen_ok = false
				gen_detail = "%s bad offer '%s'" % [pid, String(c["title"])]
				break
	_check("contracts_offers_20_ports", gen_ok, gen_detail)

	var offers := e.get_available_contracts("porto_novo", 1)
	var acc_ok := offers.size() == 4
	for i in range(3):
		acc_ok = acc_ok and bool(e.accept_contract("porto_novo", int(offers[i]["uid"]))["ok"])
	var fourth := e.accept_contract("porto_novo", int(offers[3]["uid"]))
	_check("contracts_accept_cap_3", acc_ok and (not bool(fourth["ok"])) and e.active_contracts.size() == 3,
		"active=%d" % e.active_contracts.size())

	var c0: Dictionary = e.active_contracts[0]
	var dest: String = String(c0["dest_port_id"])
	var wrong_pid := "porto_novo" if dest != "porto_novo" else "al_manar"
	var wrong := e.turn_in_contract(wrong_pid, int(c0["uid"]), ship)
	var missing := e.turn_in_contract(dest, int(c0["uid"]), ship)
	e.cargo_lots.append({"good_id": String(c0["good_id"]), "qty": int(c0["qty"]), "acquired_port": "__test__", "acquired_day": 0, "unit_cost": 1.0})
	var s_before := ship.silver
	var done := e.turn_in_contract(dest, int(c0["uid"]), ship)
	var paid := ship.silver == s_before + int(c0["reward"])
	var consumed := e.get_cargo_qty(String(c0["good_id"])) == 0
	_check("contract_delivery",
		(not bool(wrong["ok"])) and (not bool(missing["ok"])) and bool(done["ok"]) and paid and consumed and e.completed_contracts == 1 and e.active_contracts.size() == 2,
		String(done.get("msg", "")))

	var max_deadline := 0
	for a in e.active_contracts:
		max_deadline = maxi(max_deadline, int(a["deadline_day"]))
	var alerts := e.tick_daily_markets(max_deadline + 1)
	var alert_found := false
	for al in alerts:
		if String(al).begins_with("Contract expired"):
			alert_found = true
	_check("contract_expiry", e.active_contracts.is_empty() and alert_found, "alerts=%d" % alerts.size())

	# After a save/load, the same 6-day seed window regenerates matching offers
	# (including on later days in the window where deadline_day shifts forward).
	var e2 := _fresh_economy(world)
	var offers2 := e2.get_available_contracts("porto_novo", 1)
	e2.accept_contract("porto_novo", int(offers2[0]["uid"]))
	var snap: Variant = JSON.parse_string(JSON.stringify(e2.to_dict()))
	var e3 := _fresh_economy(world)
	e3.from_dict(snap)
	var held: Dictionary = e3.active_contracts[0]
	var dupe_hidden := true
	for day_check in [1, 4]:
		for c in e3.get_available_contracts("porto_novo", int(day_check)):
			if String(c["dest_port_id"]) == String(held["dest_port_id"]) and String(c["good_id"]) == String(held["good_id"]) and int(c["qty"]) == int(held["qty"]):
				dupe_hidden = false
	_check("contract_no_dupe_after_load", e3.active_contracts.size() == 1 and dupe_hidden, "")
	ship.free()

static func _deliver_offer(e: EconomyManager, ship: ShipController, offer: Dictionary) -> bool:
	e.cargo_lots.append({"good_id": String(offer["good_id"]), "qty": int(offer["qty"]),
		"acquired_port": "__test__", "acquired_day": 0, "unit_cost": 1.0})
	return bool(e.turn_in_contract(String(offer["dest_port_id"]), int(offer["uid"]), ship)["ok"])

static func _test_fulfilled_contracts(world: WorldMapData) -> void:
	var port := "porto_novo"
	var ship := _stub_ship(world, 3, 50000)
	var e := _fresh_economy(world)
	var first := e.get_available_contracts(port, 1)[0]
	var accepted := e.accept_contract(port, int(first["uid"]))
	# Legacy saves have the active contract but no record of fulfilled boards.
	var legacy := e.to_dict()
	legacy.erase("fulfilled_boards")
	e.from_dict(JSON.parse_string(JSON.stringify(legacy)))
	var held := e.get_available_contracts(port, 3)
	var hidden_uid := int(e.port_contracts[port]["list"][0]["uid"])
	var retry := e.accept_contract(port, hidden_uid)
	_check("contract_legacy_active", bool(accepted["ok"]) and held.size() < 4 and not bool(retry["ok"]))

	var silver_before := ship.silver
	var fame_before := e.trade_fame
	var delivered := _deliver_offer(e, ship, first)
	var cached := e.get_available_contracts(port, 4)
	var reloaded := _fresh_economy(world)
	reloaded.from_dict(JSON.parse_string(JSON.stringify(e.to_dict())))
	var regenerated := reloaded.get_available_contracts(port, 5)
	var same_offer: Dictionary = reloaded.port_contracts[port]["list"][0]
	var blocked := reloaded.accept_contract(port, int(same_offer["uid"]))
	_check("contract_fulfilled_once", delivered and cached.size() == held.size()
		and regenerated.size() == held.size() and not regenerated.has(same_offer)
		and not bool(blocked["ok"]) and reloaded.active_contracts.is_empty()
		and reloaded.completed_contracts == 1 and ship.silver == silver_before + int(first["reward"])
		and reloaded.trade_fame == fame_before + int(first["fame"]))

	# A day-five cache must not hide a new board at the day-six seed boundary.
	var next := reloaded.get_available_contracts(port, 6)
	_check("contract_new_window", next.size() == 4 and int(reloaded.port_contracts[port]["day"]) == 6)
	# Complete a newer offer first, then deliver an older one before its deadline.
	var late := _fresh_economy(world)
	var old := late.get_available_contracts(port, 1)[0]
	late.accept_contract(port, int(old["uid"]))
	var newer := late.get_available_contracts(port, 6)[0]
	late.accept_contract(port, int(newer["uid"]))
	var both := _deliver_offer(late, ship, newer) and _deliver_offer(late, ship, old)
	reloaded.from_dict(JSON.parse_string(JSON.stringify(late.to_dict())))
	var remaining := reloaded.get_available_contracts(port, 8)
	var replayable := false
	for offer in remaining:
		if (offer["dest_port_id"] == newer["dest_port_id"] and offer["good_id"] == newer["good_id"]
				and offer["qty"] == newer["qty"] and offer["reward"] == newer["reward"]):
			replayable = true
	_check("contract_late_delivery", both and reloaded.completed_contracts == 2 and not replayable)
	legacy["active_contracts"] = []
	reloaded.from_dict(JSON.parse_string(JSON.stringify(legacy)))
	_check("contract_legacy_clears_history", reloaded.get_available_contracts(port, 6).size() == 4)
	ship.free()

# --- 4. 15 discoveries: chart once, pay once, persist across save/load ---
static func _test_discoveries(world: WorldMapData) -> void:
	var snap_flags: Array = []
	for d in world.discoveries:
		snap_flags.append([bool(d.get("discovered", false)), bool(d.get("reported", false))])
		d["discovered"] = false
		d["reported"] = false

	var e := _fresh_economy(world)
	var ship := _stub_ship(world, 3, 0)
	var fame_expected := 0
	for d in world.discoveries:
		fame_expected += int(float(int(d["fame"])) / 2.0)
	var scans := 0
	var charted_ok := true
	while e.get_discovered_wonders_count() < world.discoveries.size() and scans < 30:
		var target: Dictionary = {}
		for d in world.discoveries:
			if not bool(d.get("discovered", false)):
				target = d
				break
		var res := e.spyglass_scan(Vector2(target["world_pos"]))
		scans += 1
		if not bool(res.get("charted", false)):
			charted_ok = false
			break
	charted_ok = charted_ok and scans == 15 and e.get_discovered_wonders_count() == 15
	_check("discoveries_chart_15", charted_ok and e.discovery_fame == fame_expected,
		"scans=%d fame=%d/%d" % [scans, e.discovery_fame, fame_expected])

	var rescan := e.spyglass_scan(Vector2(world.discoveries[0]["world_pos"]))
	_check("discoveries_no_rechart", not bool(rescan.get("charted", false)), "")

	var mult := e.get_discovery_reward_mult()
	var silver_expected := 0
	var report_fame := 0
	for d in world.discoveries:
		silver_expected += int(round(float(int(d["reward_silver"])) * mult))
		report_fame += int(d["fame"])
	var rep := e.report_all_discoveries(ship)
	var rep2 := e.report_all_discoveries(ship)
	var paid_once := bool(rep["ok"]) and int(rep["silver"]) == silver_expected and ship.silver == silver_expected
	paid_once = paid_once and (not bool(rep2["ok"])) and ship.silver == silver_expected
	_check("discoveries_single_claim", paid_once and e.discovery_fame == fame_expected + report_fame,
		"silver=%d fame=%d" % [ship.silver, e.discovery_fame])

	var econ_snap: Variant = JSON.parse_string(JSON.stringify(e.to_dict()))
	for d in world.discoveries:
		d["discovered"] = false
		d["reported"] = false
	var e2 := _fresh_economy(world)
	e2.from_dict(econ_snap)
	var persist_ok := e2.get_discovered_wonders_count() == 15 and e2.get_unreported_wonders().is_empty()
	var rep3 := e2.report_all_discoveries(ship)
	_check("discoveries_persist_roundtrip", persist_ok and not bool(rep3["ok"]), "")

	for i in range(world.discoveries.size()):
		world.discoveries[i]["discovered"] = snap_flags[i][0]
		world.discoveries[i]["reported"] = snap_flags[i][1]
	ship.free()

# --- 5. 6 mates: tavern coverage, hire/dismiss, bonuses, wages, round-trip ---
static func _test_mates(world: WorldMapData) -> void:
	var e := _fresh_economy(world)
	var seen := {}
	for p in world.ports:
		for m in e.get_tavern_mates_for_port(p):
			seen[String(m["id"])] = true
	_check("mates_tavern_coverage", seen.size() == world.mates.size() and world.mates.size() == 6, "seen=%d/6" % seen.size())

	var ship := _stub_ship(world, 2, 0)
	var broke_denied := not bool(e.recruit_mate(String(world.mates[0]["id"]), ship)["ok"])
	ship.silver = 100000
	var cost_sum := 0
	var hire_ok := true
	for i in range(3):
		var m: Dictionary = world.mates[i]
		cost_sum += int(m["hire_cost"])
		hire_ok = hire_ok and bool(e.recruit_mate(String(m["id"]), ship)["ok"])
	hire_ok = hire_ok and ship.silver == 100000 - cost_sum
	var dup_denied := not bool(e.recruit_mate(String(world.mates[0]["id"]), ship)["ok"])
	var cap_denied := not bool(e.recruit_mate(String(world.mates[3]["id"]), ship)["ok"])
	_check("mates_hire_cap_3", broke_denied and hire_ok and dup_denied and cap_denied and e.recruited_mates.size() == 3,
		"silver=%d" % ship.silver)

	var sdef: Dictionary = world.ships[2]
	var expected_wage := int(ceil(float(ship.crew) * 0.25)) + int(sdef.get("daily_wage", 2))
	var exp_speed := 0.0
	var exp_sell := 1.0 + float(e.get_captain().get("sell_bonus", 0.0))
	var exp_storm := 0.0
	for mid in e.recruited_mates:
		var md := e.get_mate_by_id(String(mid))
		expected_wage += int(md.get("daily_wage", 4))
		exp_speed += float(md.get("speed_bonus", 0.0))
		exp_sell += float(md.get("sell_bonus", 0.0))
		exp_storm += float(md.get("storm_resist", 0.0))
	var wages_ok := e.get_total_daily_wages(ship) == expected_wage
	var bonuses_ok := absf(e.get_speed_bonus() - exp_speed) < 0.0001 and absf(e.get_sell_price_mult() - exp_sell) < 0.0001 and absf(e.get_storm_resist_bonus() - exp_storm) < 0.0001
	_check("mates_wages_and_bonuses", wages_ok and bonuses_ok,
		"wage=%d speed=+%.2f sell=x%.2f" % [e.get_total_daily_wages(ship), e.get_speed_bonus(), e.get_sell_price_mult()])

	var snap: Variant = JSON.parse_string(JSON.stringify(e.to_dict()))
	var e2 := _fresh_economy(world)
	e2.from_dict(snap)
	var rt_ok := e2.recruited_mates.size() == 3
	var miss_denied := not bool(e2.dismiss_mate("comp_not_real")["ok"])
	var dis_ok := bool(e2.dismiss_mate(String(world.mates[0]["id"]))["ok"])
	var refill_ok := bool(e2.recruit_mate(String(world.mates[3]["id"]), ship)["ok"])
	_check("mates_dismiss_roundtrip", rt_ok and miss_denied and dis_ok and refill_ok and e2.recruited_mates.size() == 3, "")

	ship.silver = 3
	var m0 := ship.morale
	var note := ship.consume_day_resources({}, 1.0, 10)
	_check("mates_unpaid_wages", ship.silver == 0 and ship.morale < m0 and note.contains("unpaid"), note)
	ship.free()

# --- 5b. Sail polars & survival floors ---
static func _test_ship_survival(world: WorldMapData) -> void:
	var s := _stub_ship(world, 0, 0)
	var polar_ok := true
	for sd in world.ships:
		var sid: String = String(sd["id"])
		var irons: Dictionary = s._compute_polar_efficiency(sid, 180.0)
		var run: Dictionary = s._compute_polar_efficiency(sid, 0.0)
		var broad: Dictionary = s._compute_polar_efficiency(sid, 40.0)
		if not String(irons["label"]).begins_with("IN IRONS") or float(irons["eff"]) > 0.3:
			polar_ok = false
		if float(run["eff"]) < 1.0 or float(broad["eff"]) < 1.0:
			polar_ok = false
	_check("ship_polar_curves", polar_ok, "")

	s.water_days = 2.0
	s.consume_day_resources({"is_rain": true}, 1.0, 0)
	var rain_ok := s.water_days > 2.0
	s.water_days = 0.0
	s.food_days = 0.0
	s.crew = 5
	s.consume_day_resources({}, 1.0, 0)
	s.consume_day_resources({}, 1.0, 0)
	var floor_ok := s.crew == 4
	s.free()
	_check("ship_survival_floors", rain_ok and floor_ok, "crew_floor=%s" % str(floor_ok))

# --- 6. Save: field round-trip + .bak corrupt recovery ---
static func _test_save_roundtrip(world: WorldMapData, economy: EconomyManager, ship: ShipController, fog_img: Image) -> void:
	var slot := "verify_suite_slot"
	var sv1 := SaveManager.save_game(slot, world, ship, economy, fog_img, 7.25, "Verify Harbour")
	var ld1 := SaveManager.load_raw_slot(slot)
	var first_ok := bool(sv1["ok"]) and not ld1.is_empty() and absf(float(ld1.get("day_float", 0.0)) - 7.25) < 0.001
	var e2 := _fresh_economy(world, String(economy.active_captain_id))
	e2.from_dict(ld1.get("economy", {}))
	var fields_ok := e2.trade_fame == economy.trade_fame and e2.discovery_fame == economy.discovery_fame and e2.naval_fame == economy.naval_fame
	fields_ok = fields_ok and e2.recruited_mates == economy.recruited_mates and e2.completed_contracts == economy.completed_contracts
	fields_ok = fields_ok and e2.refit_cargo_steps == economy.refit_cargo_steps and e2.refit_cabins_steps == economy.refit_cabins_steps and e2.refit_guns_steps == economy.refit_guns_steps
	fields_ok = fields_ok and e2.cargo_lots.size() == economy.cargo_lots.size() and e2.active_contracts.size() == economy.active_contracts.size()
	_check("save_roundtrip_fields", first_ok and fields_ok, "lots=%d contracts=%d" % [e2.cargo_lots.size(), e2.active_contracts.size()])

	var sv2 := SaveManager.save_game(slot, world, ship, economy, fog_img, 8.5, "Verify Harbour")
	var primary := "user://saves/%s.json" % slot
	var cf := FileAccess.open(primary, FileAccess.WRITE)
	var wrote_corrupt := cf != null
	if cf != null:
		cf.store_string("{corrupt json!!")
		cf.close()
	var ld2 := SaveManager.load_raw_slot(slot)
	var recovered := bool(sv2["ok"]) and wrote_corrupt and not ld2.is_empty() and ld2.has("ship")
	var bf := FileAccess.open(primary + ".bak", FileAccess.WRITE)
	if bf != null:
		bf.store_string("also corrupt")
		bf.close()
	var ld3 := SaveManager.load_raw_slot(slot)
	_check("save_corrupt_recovery", recovered and ld3.is_empty(), "bak_recovered=%s" % str(recovered))

	# Slot name validation + crafted fog_raw_len / malformed nested JSON type hardening
	var bad_slots_rejected := (not SaveManager.is_valid_slot_name("../escape")) and (not SaveManager.is_valid_slot_name("a/b")) and (not SaveManager.is_valid_slot_name(""))
	bad_slots_rejected = bad_slots_rejected and (not bool(SaveManager.save_game("../escape", world, ship, economy, fog_img, 1.0, "Bad")["ok"]))
	bad_slots_rejected = bad_slots_rejected and SaveManager.load_raw_slot("../escape").is_empty()
	bad_slots_rejected = bad_slots_rejected and (not bool(SaveManager.get_slot_summary("../escape")["exists"]))

	# Non-dictionary "ship" in primary must fall back to .bak cleanly
	var sv_good := SaveManager.save_game(slot, world, ship, economy, fog_img, 9.0, "Verify Harbour")
	var sv_rot := SaveManager.save_game(slot, world, ship, economy, fog_img, 9.5, "Verify Harbour")
	var bad_type_f := FileAccess.open(primary, FileAccess.WRITE)
	if bad_type_f != null:
		bad_type_f.store_string('{"ship":"not_a_dict","meta":123}')
		bad_type_f.close()
	var ld_type_bak := SaveManager.load_raw_slot(slot)
	var type_fallback_ok := bool(sv_good["ok"]) and bool(sv_rot["ok"]) and (not ld_type_bak.is_empty()) and typeof(ld_type_bak.get("ship")) == TYPE_DICTIONARY

	# Crafted decompression bomb length & wrong nested types must not crash or corrupt fog_img
	var fog_copy := Image.create(WorldMapData.GRID_W, WorldMapData.GRID_H, false, Image.FORMAT_R8)
	fog_copy.copy_from(fog_img)
	var fog_copy_tex := ImageTexture.create_from_image(fog_copy)
	var fog_bytes_before := fog_copy.get_data()
	var crafted := {
		"economy": "invalid_economy",
		"ship": 42,
		"discovered_ports": "invalid_ports",
		"fog_raw_len": 999999999,
		"fog_deflate_b64": Marshalls.raw_to_base64(PackedByteArray([120, 156, 3, 0, 0, 0, 0, 1])),
		"day_float": 2.5,
	}
	var loaded_day := SaveManager.apply_loaded_save(crafted, world, ship, economy, fog_copy, fog_copy_tex)
	var fog_unchanged := fog_copy.get_data() == fog_bytes_before and absf(loaded_day - 2.5) < 0.001
	# Restore live ship & economy from the clean ld1 snapshot
	SaveManager.apply_loaded_save(ld1, world, ship, economy, fog_copy, fog_copy_tex)
	_check("save_hardening_guards", bad_slots_rejected and type_fallback_ok and fog_unchanged,
		"slots=%s typeBak=%s fogSafe=%s" % [str(bad_slots_rejected), str(type_fallback_ok), str(fog_unchanged)])

	for pth in [primary, primary + ".bak", primary + ".tmp"]:
		if FileAccess.file_exists(String(pth)):
			DirAccess.remove_absolute(ProjectSettings.globalize_path(String(pth)))

# --- 7. Flavor data coverage + reachability ---
static func _test_flavor_coverage(world: WorldMapData) -> void:
	_check("ports_reachable", world.reachable_port_count == world.ports.size(),
		"%d/%d" % [world.reachable_port_count, world.ports.size()])

	var arr_ok := true
	var arr_detail := ""
	for p in world.ports:
		var pid: String = String(p["id"])
		if CanonFlavor.arrival_count(pid) < 2 or CanonFlavor.arrival_line(pid, 0).is_empty() or CanonFlavor.arrival_line(pid, 1).is_empty():
			arr_ok = false
			arr_detail = pid
			break
	_check("flavor_port_arrivals_20", arr_ok, arr_detail)

	var regions := {}
	for p in world.ports:
		regions[String(p["region"])] = true
	var rum_ok := regions.size() == 5
	for r in regions.keys():
		if CanonFlavor.rumor_count(String(r)) < 8 or CanonFlavor.regional_rumor(String(r), 3).is_empty():
			rum_ok = false
	_check("flavor_regional_rumors_5", rum_ok, "regions=%d" % regions.size())

	var cor_ok := CanonFlavor.corsair_ids().size() == 4
	for cid in CORSAIR_IDS:
		for kind in ["parley", "taunt", "defeat"]:
			if CanonFlavor.corsair_line(String(cid), String(kind), 0).is_empty():
				cor_ok = false
	_check("flavor_corsair_lines_4", cor_ok, "")

	var safe := CanonFlavor.arrival_line("no_such_port").is_empty() and CanonFlavor.corsair_line("nobody", "parley").is_empty() and CanonFlavor.regional_rumor("Nowhere").is_empty()
	_check("flavor_fail_soft", safe, "")

# --- 8. Walkable town: every door reachable, arrival flavor wired ---
static func _test_port_town(world: WorldMapData, town: PortTown) -> void:
	var required := ["market", "tavern", "guild", "shipyard", "__sail__"]
	var doors_ok := true
	var detail := ""
	for p in world.ports:
		for tod in [0.42, 0.95]:
			var cfg := town._select_scene_config(String(p["id"]), String(p["region"]), float(tod))
			var doors: Array = cfg.get("doors", [])
			var ids := {}
			for d in doors:
				ids[String(d["id"])] = true
				var t := float(d["t"])
				if absf(t - clampf(t, 0.04, 0.96)) > 0.09:
					doors_ok = false
					detail = "%s door %s t=%.2f beyond walk reach" % [String(p["id"]), String(d["id"]), t]
			for rid in required:
				if not ids.has(String(rid)):
					doors_ok = false
					detail = "%s missing door %s" % [String(p["id"]), String(rid)]
	_check("town_doors_reachable", doors_ok, detail)

	var wired := true
	for pid in ["porto_novo", "stormwall", "coral_throne"]:
		var port := world.get_port_by_id(String(pid))
		town.enter_port(port, 0.42, 3)
		if town._arrival_line.is_empty():
			wired = false
		town.exit_port()
	_check("town_arrival_flavor", wired, "")

# --- 9. Naval duel state machine: start/fire/board guard, flee, win, loss ---
static func _test_naval_duel(duel: NavalDuel, ship: ShipController, economy: EconomyManager) -> void:
	var results: Array = []
	var catcher := func(res: Dictionary) -> void:
		results.append(res)
	duel.duel_finished.connect(catcher)

	var silver_before := ship.silver
	var fame_before := economy.naval_fame
	var cargo_before := economy.cargo_lots.size()
	var food_before := ship.food_days
	var water_before := ship.water_days
	var morale_before := ship.morale
	var hull_before := ship.hull_hp

	var generic_ok := CanonFlavor.corsair_id_for_vessel({"name": "Barbary Xebec", "portrait_id": "pirate_scarlet_ana"}).is_empty()
	var named_ok := CanonFlavor.corsair_id_for_vessel({"name": "Scarlet Ana — Crimson Tide", "portrait_id": "pirate_scarlet_ana"}) == "pirate_scarlet_ana"
	var t_set := {}
	for tc in [1, 4, 7]:
		t_set[CanonFlavor.corsair_line("pirate_scarlet_ana", "taunt", int(floor(float(tc) / 3.0)))] = true
	_check("duel_corsair_identity_and_taunts", generic_ok and named_ok and t_set.size() == 3, "taunts=%d" % t_set.size())

	var vessel := {"name": "Verify Corsair", "sdir": "ship_cutter", "power": 2, "portrait_id": "pirate_scarlet_ana"}
	duel.start_duel(vessel, 0.4, 14.0)
	var started := duel.active and not duel._ending and absf(duel._e_hp - duel._e_hp_max) < 0.001 and duel._e_hp_max > 0.0 and duel._p_cannons >= 2
	duel._p_reload = 0.0
	duel._fire_player_broadside()
	var fired := duel._balls.size() > 0 and duel._p_reload > 0.0
	duel._e_pos = duel._p_pos + Vector2(600.0, 0.0)
	duel._attempt_boarding()
	var far_board_guarded := duel.active and not duel._ending
	_check("duel_start_fire_board_guard", started and fired and far_board_guarded,
		"ehp=%.0f cannons=%d balls=%d" % [duel._e_hp_max, duel._p_cannons, duel._balls.size()])

	duel._finish_duel("fled", "verify flee")
	duel._finish_duel("victory_sink", "must be ignored by the ending guard")
	duel.step_duel(2.0)
	var fled: Dictionary = results[0] if results.size() > 0 else {}
	var fled_ok := results.size() == 1 and String(fled.get("outcome", "")) == "fled" and int(fled.get("silver", -1)) == 0 and not duel.active
	_check("duel_flee_single_finish", fled_ok, "results=%d" % results.size())

	duel.start_duel(vessel, 0.4, 14.0)
	var restart_clean := duel.active and duel._balls.is_empty() and not duel._ending
	duel._finish_duel("victory_board", "verify victory")
	duel.step_duel(2.0)
	var vic: Dictionary = results[1] if results.size() > 1 else {}
	var prize := int(vic.get("silver", 0))
	var vic_ok := String(vic.get("outcome", "")) == "victory_board" and prize > 0 and int(vic.get("fame", 0)) > 0
	vic_ok = vic_ok and ship.silver == silver_before + prize and economy.naval_fame == fame_before + int(vic.get("fame", 0))
	_check("duel_victory_prize_once", restart_clean and vic_ok and not duel.active, "prize=%d fame=%d" % [prize, int(vic.get("fame", 0))])

	duel.start_duel(vessel, 0.4, 14.0)
	duel._finish_duel("defeat", "verify defeat")
	duel.step_duel(2.0)
	var dres: Dictionary = results[2] if results.size() > 2 else {}
	_check("duel_defeat_cleanup", String(dres.get("outcome", "")) == "defeat" and int(dres.get("silver", 0)) == 0 and not duel.active and not duel.visible, "")

	# Restore live player state touched by the victory payout
	ship.silver = silver_before
	economy.naval_fame = fame_before
	ship.food_days = food_before
	ship.water_days = water_before
	ship.morale = morale_before
	ship.hull_hp = hull_before
	while economy.cargo_lots.size() > cargo_before:
		economy.cargo_lots.pop_back()
	duel.duel_finished.disconnect(catcher)

# --- 10. New voyage reset: clears world discoveries & ship survival/speed state ---
static func _test_new_voyage_reset(main_sea: Node2D, world: WorldMapData, economy: EconomyManager, ship: ShipController) -> void:
	# Chart and report wonder 0, chart wonder 1 (unreported), and mutate ship state
	var w0: Dictionary = world.discoveries[0]
	var w1: Dictionary = world.discoveries[1]
	var scan0 := economy.spyglass_scan(Vector2(w0["world_pos"]))
	var rep0 := economy.report_all_discoveries(ship)
	var scan1 := economy.spyglass_scan(Vector2(w1["world_pos"]))
	var pre_dirty := bool(scan0.get("charted", false)) and bool(rep0.get("ok", false)) and bool(scan1.get("charted", false))
	pre_dirty = pre_dirty and economy.get_discovered_wonders_count() == 2

	ship.morale = 22.0
	ship.half_rations = true
	ship.speed_multiplier = 3.0
	ship.hull_hp = 35.0
	ship.food_days = 3.0
	ship.water_days = 2.0
	ship.anchored = true
	ship.storm_warning = "Cyclone!"

	# Start a fresh voyage WITHOUT manually resetting discovery flags in the test
	main_sea.call("_on_start_new_voyage", "joao_navigator")

	var all_clear := economy.get_discovered_wonders_count() == 0 and economy.get_unreported_wonders().is_empty()
	for d in world.discoveries:
		if bool(d.get("discovered", false)) or bool(d.get("reported", false)):
			all_clear = false
			break

	var ship_reset := absf(ship.morale - 100.0) < 0.001
	ship_reset = ship_reset and (not ship.half_rations)
	ship_reset = ship_reset and absf(ship.speed_multiplier - 1.0) < 0.001
	ship_reset = ship_reset and absf(ship.hull_hp - ship.hull_max) < 0.001
	ship_reset = ship_reset and absf(ship.food_days - ship.max_supplies_days) < 0.001
	ship_reset = ship_reset and absf(ship.water_days - ship.max_supplies_days) < 0.001
	ship_reset = ship_reset and (not ship.anchored) and ship.storm_warning.is_empty()

	# Verify previously discovered wonder can be re-charted and claimed in the new campaign
	var silver_before := ship.silver
	var rescan := economy.spyglass_scan(Vector2(w0["world_pos"]))
	var reclaim := economy.report_all_discoveries(ship)
	var can_reclaim := bool(rescan.get("charted", false)) and bool(reclaim.get("ok", false)) and ship.silver > silver_before

	# Reset back to a clean voyage state
	main_sea.call("_on_start_new_voyage", "lorenzo_merchant")
	var clean_after := economy.get_discovered_wonders_count() == 0

	_check("new_voyage_resets_discoveries_and_ship",
		pre_dirty and all_clear and ship_reset and can_reclaim and clean_after,
		"pre=%s clear=%s ship=%s reclaim=%s" % [str(pre_dirty), str(all_clear), str(ship_reset), str(can_reclaim)])

# --- 11. Incremental minimap rect parity, cached terrain & viewport culling ---
static func _test_minimap_and_culling(main_sea: Node2D, world: WorldMapData, fog_img: Image) -> void:
	var hud: SeaHud = main_sea.get("hud")
	var terrain_precomputed := hud._minimap_terrain_bytes.size() == (WorldMapData.GRID_W / 2) * (WorldMapData.GRID_H / 2) * 4

	# Reveal a new fog patch and verify refresh_minimap_rect matches full refresh_minimap byte-for-byte
	var probe_pos := Vector2(WorldMapData.WORLD_W * 0.55, WorldMapData.WORLD_H * 0.55)
	main_sea.set("_minimap_dirty_rect", Rect2i())
	main_sea.call("_reveal_fog_around", probe_pos, 12.0)
	var dirty_rect: Rect2i = main_sea.get("_minimap_dirty_rect")
	var dirty_bounded := dirty_rect.has_area() and dirty_rect.size.x < 40 and dirty_rect.size.y < 40
	hud.refresh_minimap_rect(fog_img, dirty_rect)
	var rect_bytes := hud._minimap_img.get_data()
	hud.refresh_minimap(fog_img)
	var full_bytes := hud._minimap_img.get_data()
	var rect_parity := rect_bytes == full_bytes

	# Viewport culling on PortMarker hides discovered offscreen ports and shows onscreen ones
	var markers: Array = main_sea.get("port_markers")
	var pm0: PortMarker = markers[0]
	var was_disc := pm0.discovered
	pm0.discovered = true
	pm0.update_visual(0.016, Vector2.RIGHT, 0.0, false, false)
	var culled_offscreen := not pm0.visible
	pm0.update_visual(0.016, Vector2.RIGHT, 0.0, false, true)
	var shown_onscreen := pm0.visible
	pm0.discovered = was_disc

	# StormSystem & AiFleet accept view_rect culling cleanly
	var far_rect := Rect2(Vector2(-50000.0, -50000.0), Vector2(100.0, 100.0))
	var storms: StormSystem = main_sea.get("storm_system")
	storms.step_storms(0.016, 1.0, Vector2.ZERO, fog_img, far_rect)
	var storms_culled := not storms._had_visible_draw
	var fleet: AiFleet = main_sea.get("ai_fleet")
	fleet.step_fleet(0.016, 1.0, 0.0, fog_img, Vector2.ZERO, true, {"dir": Vector2.RIGHT}, 1.0, far_rect)
	var fleet_culled := not fleet._had_visible_draw

	# Reset back to clean voyage fog state
	main_sea.call("_on_start_new_voyage", "lorenzo_merchant")

	_check("minimap_incremental_and_culling",
		terrain_precomputed and dirty_bounded and rect_parity and culled_offscreen and shown_onscreen and storms_culled and fleet_culled,
		"terrain=%s dirty=%s parity=%s portCull=%s stormCull=%s fleetCull=%s" % [
			str(terrain_precomputed), str(dirty_bounded), str(rect_parity),
			str(culled_offscreen and shown_onscreen), str(storms_culled), str(fleet_culled)
		])

# --- 12. Flat-array worldgen BFS reachability & in-place HarbourDesk market reuse ---
static func _test_worldgen_and_harbour_reuse(main_sea: Node2D, world: WorldMapData, live_economy: EconomyManager, live_ship: ShipController) -> void:
	var all_reachable := world.reachable_port_count == world.ports.size() and world.ports.size() >= 20
	var img_ok := world.world_image != null and world.world_image.get_width() == WorldMapData.GRID_W and world.world_image.get_height() == WorldMapData.GRID_H

	var hud: SeaHud = main_sea.get("hud")
	var desk: HarbourDesk = hud.harbour_desk
	var p0: Dictionary = world.ports[0]
	var pid: String = String(p0["id"])
	live_ship.silver = maxi(live_ship.silver, 5000)
	desk.open_port(p0, 1, "market")
	var cache_ok := not desk._market_cache_goods.is_empty() and desk._market_cache_port == pid
	var reused_row := false
	var updated_in_place := false
	if cache_ok:
		var gid: String = desk._market_cache_goods[0]
		var rec_before: Dictionary = desk._market_row_widgets[gid]
		var row_id: int = rec_before["row"].get_instance_id()
		var stock_before: String = rec_before["stock_lbl"].text
		var buy_res := live_economy.execute_buy(pid, gid, 1, live_ship, 1)
		desk.refresh()
		var rec_after: Dictionary = desk._market_row_widgets[gid]
		reused_row = (rec_after["row"].get_instance_id() == row_id)
		updated_in_place = bool(buy_res["ok"]) and (rec_after["stock_lbl"].text != stock_before)
	var styles_cached := desk._btn_styles_primary.size() == 3 and desk._btn_styles_secondary.size() == 3
	desk.close_desk()
	main_sea.call("_on_start_new_voyage", "lorenzo_merchant")

	_check("worldgen_bfs_and_harbour_reuse",
		all_reachable and img_ok and cache_ok and reused_row and updated_in_place and styles_cached,
		"reach=%d/%d img=%s reuse=%s updated=%s styles=%s" % [
			world.reachable_port_count, world.ports.size(), str(img_ok),
			str(reused_row), str(updated_in_place), str(styles_cached)
		])
