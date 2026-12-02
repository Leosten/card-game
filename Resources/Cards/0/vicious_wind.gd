extends CardData

func _init():
	actions = [CardUtils.action_type.CHANNEL_REMOVE, CardUtils.action_type.STATUS_EFFECTS, CardUtils.action_type.DAMAGE]
	allowed_targets = [CardUtils.targets.SELF, CardUtils.targets.ENEMY]
	status_effects = [CardStatus.new(StatusUtils.names.STUN, 1)]
	grid_target = CardUtils.grid_target.ENEMY
	area_pattern = AreaEffectUtils.pattern_single()
	area_origin = AreaEffectUtils.pattern_origin_left_middle()

func channel_add() -> Array[CardUtils.magic_type]:
	return CompanionUtils.add_orbs(CardUtils.magic_type.WIND, channel_add_value)
