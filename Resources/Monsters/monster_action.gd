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

# Cached random origin so the preview (telegraph) and the actual resolution
# hit the same cell. Rolled once per use, then released via consume_origin().
var _cached_origin: Vector2i = Vector2i.ZERO
var _origin_rolled: bool = false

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

# Resolves the cell the pattern should be anchored on. For SELF, this is just
# the monster's own position. For RANDOM_PLAYER_CELL, a cell inside
# PLAYER_TERRITORY is rolled the first time it's asked for and then reused
# until consume_origin() is called (i.e. once the action has resolved).
func get_origin(monster_pos: Vector2i) -> Vector2i:
	match target_mode:
		MonsterUtils.target_mode.RANDOM_PLAYER_CELL:
			if not _origin_rolled:
				_cached_origin = GridUtils.random_cell_in(GridManager.PLAYER_TERRITORY)
				_origin_rolled = true
			return _cached_origin
		_:
			return monster_pos

# Call once the action has been applied, so the next cycle through this
# action rolls a fresh random cell instead of reusing the old one.
func consume_origin() -> void:
	_origin_rolled = false
