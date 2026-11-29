extends SceneTree
const ActOne = preload("res://scripts/core/opening_act_one_quest_system.gd")
const ActTwo = preload("res://scripts/core/act_two_quest_system.gd")
const ActThree = preload("res://scripts/core/act_three_quest_system.gd")
const ActFour = preload("res://scripts/core/act_four_quest_system.gd")
const ActFive = preload("res://scripts/core/act_five_quest_system.gd")
const Chronicle = preload("res://scripts/core/chronicle_system.gd")
const Epilogue = preload("res://scripts/core/chronicle_epilogue_system.gd")
const GameDataScript = preload("res://scripts/core/game_data.gd")
const BattleControllerScript = preload("res://scripts/battle/battle_controller.gd")
var failures := 0
var checks := 0
var emitted_outcomes: Array = []
func _initialize() -> void:
 var locations_data: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://data/locations.json"))
 var aurelmont: Dictionary = locations_data.get("maps", {}).get("aurelmont", {})
 _check(not aurelmont.is_empty(),"Aurelmont map exists for the Act V return path")
 var rows: Array = aurelmont.get("rows", [])
 var map_valid := not rows.is_empty()
 for row in rows:
  if str(row).length() != 20:
   map_valid = false
 _check(map_valid,"Aurelmont map rows have consistent 20-tile widths")
 var has_audience := false
 for spot in aurelmont.get("spots", []):
  if str(spot.get("story_id", "")) == "last_audience":
   has_audience = true
 _check(has_audience,"Aurelmont has a persistent Last Audience interaction for resuming Act V")
 var flags: Dictionary = {}
 _check(not bool(ActTwo.inspect("boundary_tree",flags).available),"Act II is locked before Act I")
 _check(not bool(ActThree.inspect("three_bridges",flags).available),"Act III is locked before Act II")
 _check(not bool(ActFour.inspect("quillon_archive",flags).available),"Act IV is locked before Act III")
 _check(not bool(ActFive.inspect(flags).available),"Act V is locked before Act IV")
 for pair in [["blocked_well","clear_well"],["blocked_well","test_well"],["roof_before_banner","salvage_roof_timber"],["roof_before_banner","secure_roof"],["last_convoy","escort_convoy"],["toll_book","seal_names"],["first_oath","oath_people"]]:
  var result: Dictionary = ActOne.resolve(str(pair[0]),str(pair[1]),flags)
  _check(bool(result.get("ok",false)),"Act I action: "+str(pair[1]))
  if bool(result.get("ok",false)):
   flags = result.world_flags
 _check(bool(flags.get("chapter_1_complete",false)),"Act I completion flag opens next chapter")
 var two := ActTwo.apply_boundary(flags,"shared_stewardship")
 _check(bool(two.ok),"Act II boundary resolves")
 flags = two.world_flags
 two = ActTwo.apply_hearing(flags,"protect_witness")
 _check(bool(two.ok),"Act II hearing resolves")
 flags = two.world_flags
 flags["act2_escort_captain_defeated"] = true
 two = ActTwo.apply_escort(flags,"grant_sanctuary")
 _check(bool(two.ok) and bool(two.world_flags.get("chapter_2_complete",false)),"Act II escort completes and opens Act III")
 flags = two.world_flags
 flags["act3_three_bridges_victory"] = true
 var three := ActThree.apply_bridges(flags)
 _check(bool(three.ok),"Act III bridge battle victory is accepted")
 flags = three.world_flags
 three = ActThree.apply_banner(flags,"protect_deserters")
 _check(bool(three.ok),"Act III banner choice resolves")
 flags = three.world_flags
 three = ActThree.apply_crossing(flags,"evacuate_families")
 _check(bool(three.ok) and bool(three.world_flags.get("chapter_3_complete",false)),"Act III crossing completes and opens Act IV")
 flags = three.world_flags
 var four := ActFour.apply_archive_access(flags,"coalition_mediation")
 _check(bool(four.ok),"Act IV archive access resolves")
 flags = four.world_flags
 four = ActFour.apply_archive_record(flags,"publish_verified_copy")
 _check(bool(four.ok),"Act IV record decision resolves")
 flags = four.world_flags
 four = ActFour.apply_witness(flags,"investigate_threat")
 _check(bool(four.ok) and bool(four.world_flags.get("chapter_4_complete",false)),"Act IV witness choice completes and opens Act V")
 flags = four.world_flags
 _check(not bool(flags.get("act4_witness_testimony_usable",true)),"Act IV withdrawn testimony is not made usable")
 var five := ActFive.choose_route(flags,"river_compact")
 _check(bool(five.ok),"Act V route selected")
 flags = five.world_flags
 five = ActFive.resolve_route_action(flags,"repair_ferry")
 _check(bool(five.ok),"Act V route action reaches Aurelmont")
 flags = five.world_flags
 five = ActFive.evidence_board(flags)
 _check(bool(five.ok) and int(five.world_flags.get("act5_evidence_count",0)) >= 6,"Act V evidence board carries prior act consequences")
 flags = five.world_flags
 for pair in [["granary_fire","open_granaries"],["archive_fire","save_records"],["river_fire","evacuate_quays"]]:
  five = ActFive.resolve_fire(flags,str(pair[0]),str(pair[1]))
  _check(bool(five.ok),"Act V crisis: "+str(pair[0]))
  if bool(five.ok):
   flags = five.world_flags
 _check(not bool(ActFive.resolve_fire(flags,"granary_fire","save_grain").ok),"Act V rejects replaying an already resolved crisis")
 five = ActFive.resolve_audience(flags,"open_concord")
 _check(bool(five.ok),"Act V final audience resolves")
 flags = five.world_flags
 _check(bool(flags.campaign_completed) and bool(flags.became_last_emperor) and bool(flags.empire_dissolved) and bool(flags.concord_of_free_realms_established),"ending records the last Emperor, dissolution and Concord")
 var state := Chronicle.new_state()
 _check(not Chronicle.is_unlocked(state),"Chronicle starts locked")
 _check(Chronicle.record_milestone(state,"campaign_completed"),"Chronicle records campaign completion")
 _check(Chronicle.record_milestone(state,"became_last_emperor"),"Chronicle records last Emperor milestone")
 _check(Chronicle.record_milestone(state,"empire_dissolved"),"Chronicle records dissolution milestone")
 _check(not Chronicle.record_milestone(state,"natural_old_age_death",{"cause":"battle","protagonist_id":"torren"}),"Chronicle rejects battle death as founder unlock")
 _check(not Chronicle.is_unlocked(state),"Chronicle remains locked after imperial dissolution")
 _check(Chronicle.record_milestone(state,"epilogue_completed"),"Chronicle requires and records late-life epilogue")
 _check(not Chronicle.record_milestone(state,"natural_old_age_death",{"cause":"old_age"}),"Chronicle requires founder identity")
 _check(not Chronicle.record_milestone(state,"natural_old_age_death",{"cause":"old_age","protagonist_id":"torren","age_at_death":69}),"Chronicle rejects death below the natural old-age threshold")
 _check(Chronicle.record_milestone(state,"natural_old_age_death",{"cause":"old_age","protagonist_id":"torren","age_at_death":87,"ending_id":"open_concord"}),"Chronicle accepts verified natural old-age death")
 _check(Chronicle.is_unlocked(state),"Chronicle unlocks only after all founder milestones")
 var serialized: Variant = JSON.parse_string(JSON.stringify(state))
 _check(Chronicle.is_unlocked(Chronicle.normalize_state(serialized)),"Chronicle gate survives JSON save/load normalization")
 var forged := {"milestones":{},"unlocked":true,"founder_record":{"cause":"old_age","protagonist_id":"torren"}}
 _check(not Chronicle.is_unlocked(Chronicle.normalize_state(forged)),"Chronicle ignores forged unlocked flag")
 var founder_gate := Chronicle.new_state()
 _check(not Epilogue.record_reflection(Epilogue.new_state("torren",32,"open_concord"),"the_people","local_assemblies",founder_gate).ok,"Late-life epilogue is blocked before imperial dissolution")
 _check(Chronicle.record_milestone(founder_gate,"campaign_completed"),"Founder gate campaign milestone")
 _check(Chronicle.record_milestone(founder_gate,"became_last_emperor"),"Founder gate Emperor milestone")
 _check(Chronicle.record_milestone(founder_gate,"empire_dissolved"),"Founder gate dissolution milestone")
 var late := Epilogue.new_state("torren",32,"open_concord")
 for reflection in Epilogue.REQUIRED_REFLECTIONS:
  var reflection_result := Epilogue.record_reflection(late,str(reflection),"chosen_"+str(reflection),founder_gate)
  _check(bool(reflection_result.ok),"Founder reflection: "+str(reflection))
  if bool(reflection_result.ok):
   late = reflection_result.state
 var completed_epilogue := Epilogue.complete_epilogue(late,founder_gate)
 _check(bool(completed_epilogue.ok),"Founder epilogue requires and accepts all three reflections")
 if bool(completed_epilogue.ok):
  late = completed_epilogue.state
 _check(Chronicle.record_milestone(founder_gate,"epilogue_completed"),"Chronicle records completed founder epilogue")
 _check(not Epilogue.record_natural_death(late,founder_gate).ok,"Founder cannot die by the epilogue shortcut before old age")
 _check(not Epilogue.pass_years(late,1,founder_gate).ok,"Founder age advances only in five-year passages")
 for passage in range(8):
  var aged := Epilogue.pass_years(late,Epilogue.YEARS_PER_PASSAGE,founder_gate)
  _check(bool(aged.ok),"Founder advances a natural five-year passage "+str(passage+1))
  if bool(aged.ok):
   late = aged.state
 _check(int(late.current_age) == Epilogue.MINIMUM_NATURAL_DEATH_AGE,"Founder reaches the natural-life threshold without skipping years")
 var late_serialized: Variant = JSON.parse_string(JSON.stringify(late))
 late = Epilogue.normalize_state(late_serialized)
 var natural_end := Epilogue.record_natural_death(late,founder_gate,"founder-epilogue-test-date")
 _check(bool(natural_end.ok) and str(natural_end.founder_details.cause) == "old_age","Founder death record carries explicit natural old-age provenance")
 if bool(natural_end.ok):
  _check(Chronicle.record_milestone(founder_gate,"natural_old_age_death",natural_end.founder_details),"Chronicle accepts the verified founder death record")
 _check(Chronicle.is_unlocked(founder_gate),"Chronicle unlocks after the complete late-life sequence")
 _test_burn_status_death_advances_turn()
 _test_restore_recovers_dead_active_unit()
 _test_status_death_defeats_enemy_commander()
 _test_status_death_defeats_protagonist()
 _test_restore_terminal_commander_death()
 _test_restore_terminal_protagonist_death()
 print("Campaign continuity checks: %d   Failures: %d" % [checks,failures])
 quit(1 if failures > 0 else 0)
func _test_burn_status_death_advances_turn() -> void:
 var data: Node = GameDataScript.new()
 data.reload()
 var controller = BattleControllerScript.new()
 controller.setup(data.battle_def("battle_01"),data.as_db(),90211)
 var victim = null
 for candidate in controller.units:
  if candidate.team == "enemy" and not candidate.is_commander:
   victim = candidate
   break
 if victim == null:
  for candidate in controller.units:
   if candidate.team == "player" and not candidate.is_protagonist:
    victim = candidate
    break
 if victim == null:
  _check(false,"battle fixture contains a non-terminal combatant for status-death regression")
  data.free()
  return
 for unit in controller.units:
  unit.ctb = 1000.0
 victim.ctb = 0.0
 victim.statuses["burn"] = {"turns":1,"damage":victim.hp}
 controller.begin()
 _check(not victim.is_alive(),"burn can defeat a combatant at the start of its turn")
 _check(controller.result == "","non-terminal status death does not end the battle")
 var active = controller.active_unit()
 _check(active != null and active.is_alive() and active.id != victim.id,"turn queue advances to a living unit after status death")
 _check(controller.turn_count >= 2,"status-death skip advances the battle turn counter")
 data.free()

func _test_restore_recovers_dead_active_unit() -> void:
 var data: Node = GameDataScript.new()
 data.reload()
 var source = BattleControllerScript.new()
 source.setup(data.battle_def("battle_01"),data.as_db(),90212)
 var victim = null
 for candidate in source.units:
  if candidate.team == "enemy" and not candidate.is_commander:
   victim = candidate
   break
 if victim == null:
  for candidate in source.units:
   if candidate.team == "player" and not candidate.is_protagonist:
    victim = candidate
    break
 if victim == null:
  _check(false,"battle fixture contains a non-terminal combatant for stale-save recovery")
  data.free()
  return
 source.active_id = victim.id
 victim.ctb = 0.0
 var live_snapshot: Dictionary = source.to_dict()
 var live_restored = BattleControllerScript.new()
 var live_ok: bool = live_restored.restore(data.battle_def("battle_01"),data.as_db(),live_snapshot)
 _check(live_ok,"battle restore accepts a valid living active unit")
 if live_ok:
  _check(live_restored.active_unit() != null and live_restored.active_unit().id == victim.id,"battle restore preserves the valid active turn")
 victim.hp = 0
 var stale_snapshot: Dictionary = source.to_dict()
 var stale_restored = BattleControllerScript.new()
 var stale_ok: bool = stale_restored.restore(data.battle_def("battle_01"),data.as_db(),stale_snapshot)
 _check(stale_ok,"battle restore accepts a legacy snapshot with a defeated active unit")
 if stale_ok:
  var recovered_active = stale_restored.active_unit()
  _check(stale_restored.result == "","non-terminal defeated active unit does not end the restored battle")
  _check(recovered_active != null and recovered_active.is_alive() and recovered_active.id != victim.id,"battle restore advances from a defeated active unit to a living combatant")
 data.free()

func _new_terminal_status_controller(data: Node, seed: int):
 var controller = BattleControllerScript.new()
 controller.setup(data.battle_def("battle_01"),data.as_db(),seed)
 return controller

func _find_terminal_status_unit(controller, team: String, protagonist: bool, commander: bool):
 for candidate in controller.units:
  if candidate.team != team:
   continue
  if protagonist and not candidate.is_protagonist:
   continue
  if commander and not candidate.is_commander:
   continue
  return candidate
 return null

func _prime_terminal_burn(controller, victim) -> void:
 for unit in controller.units:
  unit.ctb = 1000.0
 victim.ctb = 0.0
 victim.statuses["burn"] = {"turns":1,"damage":victim.hp}

func _record_battle_end(outcome: String) -> void:
 emitted_outcomes.append(outcome)

func _test_status_death_defeats_enemy_commander() -> void:
 var data: Node = GameDataScript.new()
 data.reload()
 var controller = _new_terminal_status_controller(data,90213)
 var commander = _find_terminal_status_unit(controller,"enemy",false,true)
 _check(commander != null,"battle fixture contains an enemy commander for terminal burn victory")
 if commander != null:
  _check(controller.def.get("victory",[]).has("defeat_commander"),"commander fixture enables the authored defeat-commander victory rule")
  _prime_terminal_burn(controller,commander)
  emitted_outcomes.clear()
  controller.battle_ended.connect(_record_battle_end)
  controller.begin()
  _check(controller.result == "victory","lethal start-of-turn burn on the enemy commander wins the battle")
  _check(emitted_outcomes.size() == 1 and emitted_outcomes[0] == "victory","commander status death emits exactly one victory outcome")
  _check(controller.turn_count == 1 and controller.active_id == commander.id,"commander victory stops the queue without advancing another turn")
 data.free()

func _test_status_death_defeats_protagonist() -> void:
 var data: Node = GameDataScript.new()
 data.reload()
 var controller = _new_terminal_status_controller(data,90214)
 var protagonist = _find_terminal_status_unit(controller,"player",true,false)
 _check(protagonist != null,"battle fixture contains the player protagonist for terminal burn defeat")
 if protagonist != null:
  _prime_terminal_burn(controller,protagonist)
  emitted_outcomes.clear()
  controller.battle_ended.connect(_record_battle_end)
  controller.begin()
  _check(controller.result == "defeat","lethal start-of-turn burn on the protagonist defeats the company")
  _check(emitted_outcomes.size() == 1 and emitted_outcomes[0] == "defeat","protagonist status death emits exactly one defeat outcome")
  _check(controller.turn_count == 1 and controller.active_id == protagonist.id,"protagonist defeat stops the queue without advancing another turn")
 data.free()

func _test_restore_terminal_commander_death() -> void:
 var data: Node = GameDataScript.new()
 data.reload()
 var source = _new_terminal_status_controller(data,90215)
 var commander = _find_terminal_status_unit(source,"enemy",false,true)
 _check(commander != null,"battle fixture contains an enemy commander for terminal snapshot recovery")
 if commander != null:
  source.active_id = commander.id
  source.turn_count = 7
  commander.hp = 0
  var snapshot: Dictionary = source.to_dict()
  var restored = BattleControllerScript.new()
  emitted_outcomes.clear()
  restored.battle_ended.connect(_record_battle_end)
  var restored_ok: bool = restored.restore(data.battle_def("battle_01"),data.as_db(),snapshot)
  _check(restored_ok,"restore accepts a legacy snapshot with a defeated enemy commander")
  if restored_ok:
   _check(restored.result == "victory","restore resolves a defeated commander as victory under the authored rule")
   _check(emitted_outcomes.size() == 1 and emitted_outcomes[0] == "victory","terminal commander snapshot emits exactly one victory outcome")
   _check(restored.turn_count == 7 and restored.active_id == commander.id,"terminal commander restore preserves the saved turn and does not advance the queue")
 data.free()

func _test_restore_terminal_protagonist_death() -> void:
 var data: Node = GameDataScript.new()
 data.reload()
 var source = _new_terminal_status_controller(data,90216)
 var protagonist = _find_terminal_status_unit(source,"player",true,false)
 _check(protagonist != null,"battle fixture contains the protagonist for terminal snapshot recovery")
 if protagonist != null:
  source.active_id = protagonist.id
  source.turn_count = 9
  protagonist.hp = 0
  var snapshot: Dictionary = source.to_dict()
  var restored = BattleControllerScript.new()
  emitted_outcomes.clear()
  restored.battle_ended.connect(_record_battle_end)
  var restored_ok: bool = restored.restore(data.battle_def("battle_01"),data.as_db(),snapshot)
  _check(restored_ok,"restore accepts a legacy snapshot with a defeated protagonist")
  if restored_ok:
   _check(restored.result == "defeat","restore resolves a defeated protagonist as defeat")
   _check(emitted_outcomes.size() == 1 and emitted_outcomes[0] == "defeat","terminal protagonist snapshot emits exactly one defeat outcome")
   _check(restored.turn_count == 9 and restored.active_id == protagonist.id,"terminal protagonist restore preserves the saved turn and does not advance the queue")
 data.free()

func _check(ok: bool, label: String) -> void:
 checks += 1
 if ok:
  print("  ok  "+label)
 else:
  failures += 1
  print("  FAIL  "+label)
