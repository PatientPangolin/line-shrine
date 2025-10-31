extends Area2D

@onready var SpawnParticles = $SpawnParticles
@onready var AOE = $AOE
@onready var AOEColl = $AOE/CollisionShape2D
@onready var AOESprite = $AOE/Sprite2D
@onready var Orb = $Orb

@onready var Game = get_parent()

var tagged = false

var shard_value = 5

var type = 0
var aoe_color : Color

const COLOR_ZERO = Color("2600af") # Blue / Slowness
const COLOR_ONE = Color("82ffe8") # Hide
const COLOR_TWO = Color("00e284") # Poison
const COLOR_THREE = Color("e000a5") # Darkness


func _ready():
	AOEColl.disabled = true
	$AOE.collision_layer = 2
	start()
	get_type()
	$Timer.start() # Start spawning timer
	Game.finish_reached.connect(_on_finish_reached)
	$AnimationPlayer.play("spawn")
	$ShardValue.text = str(shard_value)

func get_type():
	type = randi_range(0, 3) # Random type of AOE
	match type:
		0:
			Orb.modulate = COLOR_ZERO
			aoe_color = COLOR_ZERO
			AOESprite.self_modulate = COLOR_ZERO
		1:
			Orb.modulate = COLOR_ONE
			AOESprite.self_modulate = COLOR_ONE
			aoe_color = COLOR_ONE
		2:
			Orb.modulate = COLOR_TWO
			AOESprite.self_modulate = COLOR_TWO
			aoe_color = COLOR_TWO
		3:
			Orb.modulate = COLOR_THREE
			AOESprite.self_modulate = COLOR_THREE
			aoe_color = COLOR_THREE

func start():
	AOEColl.disabled = true
	SpawnParticles.emitting = true
	$AOE.collision_layer = 2
	AOE.hide() # AOE should only be visible when spreading

func _on_area_entered(area):
	if area.name == "Player" and tagged	== false:
		if area.trail_disabled == false:
			Game.shrine_tagged()
			$Sprite2D.modulate = Color("e57900")
			tagged = true

func _on_finish_reached():
	if tagged or $Timer.wait_time == 7:
		#Game.get_node("Player").add_shards(shard_value)
		queue_free()
	else:
		queue_free()

func _on_timer_timeout():
	if $AOE/CollisionShape2D.disabled == true: # When AOE should be started
		$AOE/CollisionShape2D.disabled = false
		$AOE.collision_layer = 1
		$AOE.show()
		start_aoe()
		$Timer.wait_time = randi_range(7, 14)
		$Timer.start()
	else:
		$AOE/CollisionShape2D.disabled = true
		$AOE.collision_layer = 2
		$AnimationPlayer.play("aoe_despawn")

func start_aoe():
	AOEColl.disabled = false
	$AOE.collision_layer = 1
	$AOE/Sprite2D.self_modulate = aoe_color
	$AnimationPlayer.play("aoe_spread")

func _on_animation_player_animation_finished(anim_name):
	if anim_name == "aoe_despawn":
		AOEColl.disabled = true
		$AOE.collision_layer = 2
		$Timer.wait_time = 4
		$Timer.start()
