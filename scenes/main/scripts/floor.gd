extends TileMapLayer

# 31 x 31 grid

const TILES = [Vector2i(0, 0), Vector2i(1, 0), Vector2i(2, 0), Vector2i(3, 0), Vector2i(0, 1), Vector2i(1, 1), Vector2i(2, 1), Vector2i(3, 1)]

func draw_floor():
	for i in range(62):
		for j in range(62):
			set_cell(Vector2i(i, j), 0, TILES[randi_range(0, 7)])

func _ready():
	draw_floor()


func remove_tile(global_coords : Vector2, delay : float):
	var coords = local_to_map(global_coords)
	if get_cell_atlas_coords(coords) != Vector2i(2, 2):
		set_cell(coords, 0, Vector2i(1, 2))
		var timer = Timer.new()
		timer.wait_time = 1
		await get_tree().create_timer(delay).timeout
		set_cell(coords, 0, Vector2i(0, 2))

func get_adjacent_cells(global_coords : Vector2):
	var coords = local_to_map(global_coords)
	var cells = get_surrounding_cells(coords)
	var cell_types = []
	for cell in cells:
		cell_types.append(get_cell_atlas_coords(cell))
	return cell_types

func set_safe_zone(global_coords : Vector2):
	print("set safe zone")
	var local = local_to_map(global_coords)
	local.y += 1
	set_cell(local, 0, Vector2i(2, 2))
	var cells = get_surrounding_cells(local)
	print(cells)
	for cell in cells:
		set_cell(cell, 0, Vector2i(2, 2))
		var cells2 = get_surrounding_cells(cell)
		for cell2 in cells2:
			set_cell(cell2, 0, Vector2i(2, 2))
			var cells3 = get_surrounding_cells(cell2)
			for cell3 in cells3:
				set_cell(cell3, 0, Vector2i(2, 2))
