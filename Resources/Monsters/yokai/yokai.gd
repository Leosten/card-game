extends MonsterData

func _init():
	super()
	var random_attack := MonsterAction.new("random_attack", MonsterUtils.action_types.DAMAGE, 3)
	random_attack.target_mode = MonsterUtils.target_mode.RANDOM_PLAYER_CELL
	random_attack.set_area_of_effect(AreaEffectUtils.pattern_single(), AreaEffectUtils.pattern_origin_single())

	action_cycle = [
		MonsterAction.new("defend", MonsterUtils.action_types.SHIELD, 2, 2),
		random_attack
	]
