extends Area2D

# SLICER SHRINE
# - Spinning blade damaging the player when touched
# - A button connected to the shrine with a line
# - When the button is pressed, the blades are disabled

@onready var Sprite = $Sprite2D
@onready var Game = get_parent()
@onready var Anim = $AnimationPlayer

var tagged = false

var hostile = false

func _ready():
	# Place the button and draw a line to the button
	$Button.global_position.x = randi_range(global_position.x +100, global_position.x + 300)
	if randi_range(0, 1) == 1:
		$Button.global_position.x *= -1
	$Button.global_position.y = randi_range(global_position.y + 100, global_position.y + 300)
	if randi_range(0, 1) == 1:
		$Button.global_position.y *= -1
	$Button.global_position.x = clamp($Button.global_position.x, 0, 1985)
	$Button.global_position.y = clamp($Button.global_position.y, 0, 1985)
	$Line2D.add_point(global_position)
	$Line2D.add_point($Button.global_position)
	$SpawnParticles.emitting = true
	Game.finish_reached.connect(_on_finish_reached)

	Anim.play("rotate")

func _on_area_entered(area):
	if area.name == "Player":
		if area.trail_disabled == false and tagged	== false:
			modulate = Color("e57900")
			Game.shrine_tagged()
			tagged = true


func _on_finish_reached():
	if tagged:
		Game.get_node("Player").add_shards(20)
		queue_free()
	else:
		queue_free()

func _on_button_area_entered(area):
	if area.name == "Player":
		$Button.modulate = Color("ffffff69")
		$Blade.collision_layer = 2 # Disable collision
		Anim.stop()
		$Blade.hide()
		$Line2D.hide()
		$Button.hide()
