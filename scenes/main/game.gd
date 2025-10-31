extends Node2D

# The game script handles:
# - Shrine spawning, different stages, round mechanics
# - The player's trail and partially movement
# - Ambient sounds
# - Line drawing for other objects

@onready var ShopCanvas = $Shop/CanvasLayer
@onready var Player = $Player
@onready var Trail = $Line2D
@onready var CursorAnimation = $Cursor/AnimationPlayer
@onready var Cursor = $Cursor
@onready var UIAnimation = $Player/UI/AnimationPlayer
@onready var Finish = $Finish
@onready var Minimap = $Player/UI/CanvasLayer/Minimap

signal finish_reached
signal start

var stage = 1
var shrines_in_level = 0 # Number of shrines in level

var ancient_fire = 0 # High score "currency"

var all_shrines_tagged = false

var SOUND = {
	"StartRumble" : $StartRumble,
	"ShrineTagged" : $ShrineTagged
}

var line_position_1 = Vector2(0, 0)
var line_position_2 = Vector2(0, 0)

# ============================== READY ==============================
func _ready():
	load_stage()
	load_options()
	ShopCanvas.hide()
	CursorAnimation.play("idle")
	start_round()
	Input.mouse_mode = Input.MOUSE_MODE_CONFINED

# ============================== PROCESS ==============================

func _process(delta):
	# Click action is here to get the global positions
	##if Input.is_action_just_pressed("Click"):
	var pos = get_global_mouse_position()
	Player.target = pos
	Player.look_at(pos)
	Cursor.position = pos
	Minimap.draw_player_position(Player.global_position)
	if Player.trail_disabled == false:
		Trail.add_point(Player.global_position)


# ============================== GENERATION ==============================

func spawn_shrine(shrine_name):
	print("Shrine spawned", stage)
	shrines_in_level += 1
	var path = "res://scenes/shrines/" + shrine_name + ".tscn"
	var shrine = load(path).instantiate()
	add_child(shrine)
	shrine.position.x = randi_range(50, 1950)
	shrine.position.y = randi_range(50, 1950)
	if shrine_name == "shrine_shop":
		print("Spawn shop")
		$Floor2.set_safe_zone(shrine.global_position)
		Minimap.draw_shop(shrine.global_position)

func start_shop():
	$Shop.start()
	get_tree().paused = true

func start_round():
	Finish.toggle_orange_finish(false)
	$Floor2.draw_floor()
	$StartRumble.play()
	get_node("Player/UI/CanvasLayer/AncientFire").hide()
	shrines_in_level = 0
	Trail.clear_points()

	Finish.position.x = randi_range(50, 1700)
	Finish.position.y = randi_range(400, 1700)
	Minimap.draw_map(Finish.position)

	if stage > 2:
		if randi_range(0, 1) == 0:
			spawn_shrine("shrine_shop")
	UIAnimation.play("shake")
	# Only show entrance in first stage
	if stage == 1:
		$Entrance.show()
		Player.target = Vector2(150, 150)
	else:
		$Entrance.hide()

	if all_shrines_tagged == true:
		stage += 1
	all_shrines_tagged = false

	$Stage.text = str(stage)



	# Shrine number increases gradually until stage 8
	if stage < 7:
		for i in range(stage):
			spawn_shrine("shrine_basic")
	else:
		for i in range(8):
			spawn_shrine("shrine_basic")

	if stage >= 5 and stage <= 10:
		for i in range(randi_range(1, stage - 2)):
			spawn_shrine("shrine_aoe")

	if stage >= 11:
		for i in range(randi_range(1, 3)):
			spawn_shrine("shrine_stomper")

	if stage >= 12:
		for i in range(randi_range(1, 3)):
			spawn_shrine("shrine_basic")
		for i in range(randi_range(1, 4)):
			spawn_shrine(("shrine_aoe"))
		for i in range(randi_range(0, 2)):
			spawn_shrine("shrine_stomper")

	if stage >= 14:
		for i in range(randi_range(1, 5)):
			spawn_shrine("shrine_basic")
		for i in range(randi_range(1, 4)):
			spawn_shrine(("shrine_slicer"))
		for i in range(randi_range(0, 1)):
			spawn_shrine("shrine_stomper")

	for i in range(randi_range(2, 5)):
		var chest = load("res://scenes/chest.tscn").instantiate()
		chest.position.x = randi_range(50, 1950)
		chest.position.y = randi_range(50, 1950)
		add_child(chest)


	$Player/UI/CanvasLayer/TaggedCount2.text = "/" + str(shrines_in_level)
	UIAnimation.play("RESET") # Otherwise colour from all tagged anim. stays
	emit_signal("start")

# ============================== SIGNALS ==============================

func _on_finish_finish_reached():
	# When all shrines in a stage are tagged, the player receives ancient fire for every tagged shrine
	if $Player/UI.tagged == shrines_in_level:
		all_shrines_tagged = true
		ancient_fire += shrines_in_level
		save_fire()
		get_node("Player/UI/CanvasLayer/FireCount").text = str(ancient_fire)
	for child in get_children():
		if child.is_in_group("chest"):
			child.queue_free()
	$LevelFinished.play()
	emit_signal("finish_reached")
	start_round()

func shrine_tagged():
	$ShrineTagged.pitch_scale = randf_range(0.5, 1.1)
	$ShrineTagged.play()
	get_node("Player/UI").update_tagged()
	if $Player/UI.tagged == shrines_in_level:
		Finish.toggle_orange_finish(true)
		get_node("Player/UI").all_shrines_tagged()

# ============================== FILE HANDLING ==============================

func load_options():
	var file = FileAccess.open("user://options_save_file.save", FileAccess.READ)
	var options = file.get_var()
	$CanvasModulate.color.v = options["brightness"]
	file.close()

func load_stage():
	var file = FileAccess.open("user://stage_selected.save", FileAccess.READ)
	stage = file.get_var()
	file.close()

func save_fire():
	var file = FileAccess.open("user://ancient_fire.save", FileAccess.WRITE)
	file.store_var(ancient_fire)
	file.close()

# ============================== LINE DRAWING ==============================
# Line drawing has to be called inside of game.gd, since a line drawn from a shrine's script makes the line's coordinates local, displacing the line
func draw_line_from_game(position1, position2):
	line_position_1 = position1
	line_position_2 = position2
	queue_redraw()

func _draw():
	draw_line(line_position_1, line_position_2, Color("cb33ff"), 10)


func _on_collision_timer_timeout() -> void:
	if $Line2D.points.has(Player.global_position):
		print(Player.global_position)


func _on_break_timer_timeout() -> void:
	var cell_type = $Floor2.get_cell_atlas_coords($Floor2.local_to_map(Player.global_position))
	if cell_type == Vector2i(0, 2):
		Player.fall()
	else:
		$Floor2.remove_tile(Player.global_position, Player.break_delay)
		##var adjacent_cells = $Floor2.get_adjacent_cells(Player.global_position)
		##var void_cells = 0
		##for cell in adjacent_cells:
		##	if cell == Vector2i(0, 2):
		##		void_cells += 1
	##if void_cells >= 3:
		##	Player.fall()


func _on_hidden() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _on_tree_exiting() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _on_mob_spawner_timeout() -> void:
	$MobSpawner.wait_time = randi_range(5, 15)
	for i in range(3):
		var mob = load("res://scenes/crab.tscn").instantiate()
		mob.position.x = randi_range(50, 1950)
		mob.position.y = randi_range(50, 1950)
		add_child(mob)
	$MobSpawner.start()
