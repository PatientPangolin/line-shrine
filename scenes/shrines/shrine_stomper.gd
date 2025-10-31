extends Area2D

@export var spread_finished = false
@onready var Game = get_parent()

var tagged = false

var hostile = false
var expanding = true

var shard_value = 10

func _ready():
	$Stomp/StompArea/CollisionShape2D.disabled = true
	$StompImpact.stop()
	$Spawn.emitting = true
	var node = get_parent()
	node.finish_reached.connect(_on_finish_reached)
	$AnimationPlayer.play("spawn")
	$ShardValue.text = str(shard_value)


func _on_area_entered(area):
	if area.name == "Player":
		if area.trail_disabled == false and tagged	== false:
			Game.shrine_tagged()
			modulate = Color("e57900")
			tagged = true

func _on_finish_reached():
	if tagged:
		#get_parent().get_node("Player").add_shards(shard_value)
		queue_free()
	else:
		queue_free()


func _on_timer_timeout():
	$StompImpact.play()
	$Stomp/StompArea/CollisionShape2D.disabled = false
	$AnimationPlayer.play("stomp")
	$Timer.wait_time = randi_range(2, 5)



func _on_animation_player_animation_finished(anim_name):
	$StompImpact.stop()
