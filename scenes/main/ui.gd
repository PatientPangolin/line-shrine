extends Control

@onready var Shards = $CanvasLayer/Shards

@onready var HP1 = $CanvasLayer/Control/Health1
@onready var HP2 = $CanvasLayer/Control/Health2
@onready var HP3 = $CanvasLayer/Control/Health3
@onready var HP4 = $CanvasLayer/Control/Health4
@onready var HP5 = $CanvasLayer/Control/Health5
@onready var HP6 = $CanvasLayer/Control/Health6

var tagged = 0

# ==================== SETUP ====================

func _ready():
	$CanvasLayer/AncientFire.hide()
	$CanvasLayer/EscapeMenu.hide()
	$CanvasLayer/DeathMenu.hide()

# ==================== HP ====================

func update_health(health):
	match health:
		0:
			HP1.hide()
			HP2.hide()
			HP3.hide()
			HP4.hide()
			HP5.hide()
			HP6.hide()
		1:
			HP1.show()
			HP2.hide()
			HP3.hide()
			HP4.hide()
			HP5.hide()
			HP6.hide()
		2:
			HP1.show()
			HP2.show()
			HP3.hide()
			HP4.hide()
			HP5.hide()
			HP6.hide()
		3:
			HP1.show()
			HP2.show()
			HP3.show()
			HP4.hide()
			HP5.hide()
			HP6.hide()
		4:
			HP1.show()
			HP2.show()
			HP3.show()
			HP4.show()
			HP5.hide()
			HP6.hide()
		5:
			HP1.show()
			HP2.show()
			HP3.show()
			HP4.show()
			HP5.show()
			HP6.hide()
		6:
			HP1.show()
			HP2.show()
			HP3.show()
			HP4.show()
			HP5.show()
			HP6.show()

# ==================== SHARDS ====================

func update_shards(shards):
	Shards.text = str(shards)


# ==================== SIGNALS ====================

func _on_return_pressed():
	get_tree().paused = false
	Input.mouse_mode = Input.MOUSE_MODE_CONFINED
	$CanvasLayer/EscapeMenu.hide()

func _on_quit_pressed():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/main/main_menu.tscn")

# ==================== VISIBILITY ====================

func show_escape_menu():
	$CanvasLayer/EscapeMenu.show()

func show_death_menu():
	$CanvasLayer/DeathMenu.show()

# ==================== TAGGING ====================

func update_tagged():
	tagged += 1
	$CanvasLayer/TaggedCount.text = str(tagged)

func all_shrines_tagged():
	$AnimationPlayer.play("all_tagged")
	$CanvasLayer/AncientFire.show()
