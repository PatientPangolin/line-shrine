extends Node2D

@onready var ShopCanvas = $Shop/CanvasLayer
@onready var Player = $Player
@onready var Trail = $Line2D
@onready var CursorAnimation = $Cursor/AnimationPlayer
@onready var Cursor = $Cursor
@onready var UIAnimation = $Player/UI/AnimationPlayer
@onready var Finish = $Finish
@onready var Minimap = $Player/UI/CanvasLayer/Minimap

func _ready():
	Minimap.hide()
	get_node("Player/UI/CanvasLayer/TaggedCount").hide()
	get_node("Player/UI/CanvasLayer/TaggedCount2").hide()
func _process(delta):
	if Input.is_action_just_pressed("Click"):
		var pos = get_global_mouse_position()
		$Player.target = pos
		$Player.look_at(pos)
		$Cursor.position = pos
		Minimap.draw_player_position(Player.global_position)
	if Player.trail_disabled == false:
		Trail.add_point(Player.global_position)


func _on_exit_pressed():
	get_tree().change_scene_to_file("res://scenes/main/main_menu.tscn")
