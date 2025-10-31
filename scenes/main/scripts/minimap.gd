extends Control

var finish_pos = Vector2(0, 0)
var shop_pos = Vector2i(0, 0)
var shop_exists = false

func _ready():
	pass
	#draw_player_position(Vector2(1000, 1000))

func draw_map(finish_coords):
	shop_exists = false
	for i in range(8):
		for j in range(8):
			$TileMap.set_cell(0, Vector2i(j, i), 1, Vector2(1, 0), 0)
	finish_coords.x = remap(finish_coords.x, 50, 1700, 0, 7)
	finish_coords.y = remap(finish_coords.y, 50, 1700, 0, 7)
	finish_pos = finish_coords
	$TileMap.set_cell(0, round(finish_coords), 1, Vector2i(0, 0), 0)

func draw_player_position(pos):
	for i in range(8):
		for j in range(8):
			$TileMap.set_cell(0, Vector2i(j, i), 1, Vector2(1, 0), 0)
	$TileMap.set_cell(0, round(finish_pos), 1, Vector2i(0, 0), 0)
	if shop_exists == true:
		$TileMap.set_cell(0, round(shop_pos), 1, Vector2i(3, 0))
	pos.x = remap(pos.x, 0, 1950, 0, 7)
	pos.y = remap(pos.y, 0, 1950, 0, 7)
	$TileMap.set_cell(0, pos, 1, Vector2i(2, 0), 0)

func draw_shop(shop_coords):
	shop_coords.x = remap(shop_coords.x, 50, 1700, 0, 7)
	shop_coords.y = remap(shop_coords.y, 50, 1700, 0, 7)
	shop_pos = shop_coords
	$TileMap.set_cell(0, round(shop_coords), 1, Vector2i(3, 0), 0)
	shop_exists = true
