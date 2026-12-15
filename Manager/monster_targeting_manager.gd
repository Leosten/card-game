class_name MonsterTargetingManager
extends Node

## Resolves every monster's targeting for the upcoming turn in a single,
## centralized pass, so random rolls are coordinated across monsters instead
## of each action rolling independently and lazily:
## - First records every deterministic SELF-mode (melee) action's affected
##   cells this turn, since those are fixed by each monster's own grid
##   position and pattern.
## - Then rolls every random action in level_monsters order:
##   - RANDOM_PLAYER_CELL: truly random; only avoids duplicating itself and
##     other monsters' random rolls so far this turn.
##   - RANDOM_PLAYER_CELL_TARGETED: same as above, plus avoids this turn's
##     melee cells, so it never lands on a cell a melee attack already hits.
func resolve_turn_targets(monsters: Array[MonsterData]) -> void:
	var melee_cells: Array[Vector2i] = []
	for monster in monsters:
		var action := monster.get_action()
		if action.target_mode == MonsterUtils.target_mode.SELF:
			melee_cells.append_array(TargetingUtils.get_monster_action_affected_cells(monster.grid_position, action))

	var claimed_cells: Array[Vector2i] = []
	for monster in monsters:
		var action := monster.get_action()
		var excluded: Array[Vector2i]
		match action.target_mode:
			MonsterUtils.target_mode.RANDOM_PLAYER_CELL:
				excluded = claimed_cells
			MonsterUtils.target_mode.RANDOM_PLAYER_CELL_TARGETED:
				excluded = claimed_cells + melee_cells
			_:
				continue
		var cells := GridUtils.random_distinct_cells_in(GridManager.PLAYER_TERRITORY, action.target_count, excluded)
		action.set_origins(cells)
		claimed_cells.append_array(cells)
