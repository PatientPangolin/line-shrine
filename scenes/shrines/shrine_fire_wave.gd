extends Area2D

@onready var SpawnParticles = $SpawnParticles

@onready var Game = get_parent()

var tagged = false

var type = 0
var aoe_color : Color

const COLOR_ZERO = Color("2600af") # Blue / Slowness
const COLOR_ONE = Color("82ffe8") # Hide
const COLOR_TWO = Color("00e284") # Poison
const COLOR_THREE = Color("e000a5") # Darkness


func _ready():
	start()
	$Timer.start() # Start spawning timer
	Game.finish_reached.connect(_on_finish_reached)

func start():
	SpawnParticles.emitting = true
	$Wave.hide()

func _on_area_entered(area):
	if area.name == "Player" and tagged	== false:
		if area.trail_disabled == false:
			Game.shrine_tagged()
			$Sprite2D.modulate = Color("e57900")
			tagged = true

func _on_finish_reached():
	if tagged or $Timer.wait_time == 7:
		#Game.get_node("Player").add_shards(5)
		queue_free()
	else:
		queue_free()

func _on_timer_timeout():
	if $Timer.wait_time == 4: # When AOE should be started
		$Timer.wait_time = 7
		$Timer.start()
	elif $Timer.wait_time == 7:
		$Timer.wait_time = 4
		$Timer.start()
