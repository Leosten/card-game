class_name MonsterAction

extends Resource

@export var name = ""
@export var type : MonsterUtils.action_types
@export var damage : int = 0
@export var shield : int = 0
@export var heal : int = 0
@export var area_pattern: Array[Vector2i] = []
@export var area_origin: Vector2i = Vector2i.ZERO
@export var target_mode: MonsterUtils.target_mode = MonsterUtils.target_mode.SELF
# How many independent random cells to roll for RANDOM_PLAYER_CELL(_TARGETED).
@export var target_count: int = 1

# Cached random origins so the preview (telegraph) and the actual resolution
# hit the same cells. Rolled once per use, then released via consume_origin().
var _cached_origins: Array[Vector2i] = []

func _init(p_name : String = "", p_type : MonsterUtils.action_types = MonsterUtils.action_types.DAMAGE, p_damage: int = 0, p_shield = 0, p_heal = 0):
	name = p_name
	type = p_type
	damage = p_damage
	shield = p_shield
	heal = p_heal
	pass

func set_area_of_effect(area: Array[Vector2i], origin: Vector2i):
	area_pattern = area
	area_origin = origin

# Resolves the cell(s) the pattern should be anchored on. For SELF, this is
# just the monster's own position. For RANDOM_PLAYER_CELL(_TARGETED),
# target_count cells inside PLAYER_TERRITORY are rolled the first time they're
# asked for and then reused until consume_origin() is called (i.e. once the
# action has resolved). Normally these are pre-seeded by
# MonsterTargetingManager.resolve_turn_targets() via set_origins() at the
# start of the turn, coordinated against other monsters; the roll below is
# only a safety-net fallback (it can't know about other monsters' cells).
func get_origins(monster_pos: Vector2i) -> Array[Vector2i]:
	match target_mode:
		MonsterUtils.target_mode.RANDOM_PLAYER_CELL, MonsterUtils.target_mode.RANDOM_PLAYER_CELL_TARGETED:
			if _cached_origins.is_empty():
				_cached_origins = GridUtils.random_distinct_cells_in(GridManager.PLAYER_TERRITORY, target_count)
			return _cached_origins
		_:
			return [monster_pos]

# Externally seeds the cached origin cells (used by MonsterTargetingManager to
# centrally resolve every monster's random targeting at the start of a turn).
func set_origins(cells: Array[Vector2i]) -> void:
	_cached_origins = cells

# Call once the action has been applied, so the next cycle through this
# action rolls a fresh set of random cells instead of reusing the old ones.
func consume_origin() -> void:
	_cached_origins = []
