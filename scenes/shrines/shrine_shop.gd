extends Area2D

@onready var Sprite = $Sprite2D
@onready var Game = get_parent()

var tagged = false

var hostile = false

var shard_value = 1

func _ready():
	$SpawnParticles.emitting = true
	Game.finish_reached.connect(_on_finish_reached)
	$AnimationPlayer.play("spawn")
	$ShardValue.text = str(shard_value)

func _on_area_entered(area):
	if area.name == "Player":
		if area.trail_disabled == false and tagged	== false:
			modulate = Color("e57900")
			Game.shrine_tagged()
			tagged = true
			Game.start_shop()

func _on_finish_reached():
	if tagged:
		Game.get_node("Player").add_shards(shard_value)
		queue_free()
	else:
		queue_free()
