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

# All cells inside bounds, in row-major order.
static func cells_in(bounds: Rect2i) -> Array[Vector2i]:
	var cells: Array[Vector2i] = []
	for y in range(bounds.position.y, bounds.end.y):
		for x in range(bounds.position.x, bounds.end.x):
			cells.append(Vector2i(x, y))
	return cells

# Draws up to `count` distinct cells inside bounds, excluding any cell already
# present in `excluded`. Never returns duplicate cells; if fewer than `count`
# free cells remain, returns as many as are available rather than overlapping.
static func random_distinct_cells_in(bounds: Rect2i, count: int, excluded: Array[Vector2i] = []) -> Array[Vector2i]:
	var pool: Array[Vector2i] = []
	for cell in cells_in(bounds):
		if not excluded.has(cell):
			pool.append(cell)
	pool.shuffle()
	return pool.slice(0, mini(count, pool.size()))
