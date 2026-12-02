class_name GridUtils

const SQUARE_SOURCE_ID := 1
const PLAYER_SQUARE_ALT_ID := 1
const ENEMY_SQUARE_ALT_ID := 2
const HIGHLIGHT_SQUARE_ALT_ID := 3
const ENEMY_HIGHLIGHT_SQUARE_ALT_ID := 5
const ENEMY_HIGHLIGHT_SQUARE_GLOW_ALT_ID := 6

static func random_cell_in(bounds: Rect2i) -> Vector2i:
	return Vector2i(
		randi_range(bounds.position.x, bounds.end.x - 1),
		randi_range(bounds.position.y, bounds.end.y - 1)
	)
