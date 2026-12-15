extends MonsterData

func _init():
	super()
	var double_random_attack := MonsterAction.new("double_random_attack", MonsterUtils.action_types.DAMAGE, 3)
	double_random_attack.target_mode = MonsterUtils.target_mode.RANDOM_PLAYER_CELL_TARGETED
	double_random_attack.target_count = 2
	double_random_attack.set_area_of_effect(AreaEffectUtils.pattern_single(), AreaEffectUtils.pattern_origin_single())

	action_cycle = [
		MonsterAction.new("attack", MonsterUtils.action_types.DAMAGE, 6),
		double_random_attack
	]
