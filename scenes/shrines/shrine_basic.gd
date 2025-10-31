extends Area2D

@onready var Sprite = $Sprite2D
@onready var Game = get_parent()

var tagged = false

var hostile = false

var shard_value = 2

func _ready():
	$SpawnParticles.emitting = true
	hostile = randi_range(0, 1)
	if hostile:
		Sprite.texture = load("res://assets/shrines/shrine_basic_hostile.png")
		$Light1.show()
		$Light2.show()
		$Timer.start()
	else:
		Sprite.texture = load("res://assets/shrines/shrine_basic.png")
		$Light1.hide()
		$Light2.hide()
	Game.finish_reached.connect(_on_finish_reached)
	$AnimationPlayer.play("spawn")
	$ShardValue.text = str(shard_value)

func _on_area_entered(area):
	if area.name == "Player":
		if area.trail_disabled == false and tagged	== false:
			modulate = Color("e57900")
			Game.shrine_tagged()
			tagged = true

func _on_finish_reached():
	if tagged:
		#Game.get_node("Player").add_shards(shard_value)
		queue_free()
	else:
		queue_free()

func _on_timer_timeout():
	for i in range(randi_range(1, 2)):
		spawn_bullet()

func spawn_bullet():
	var bullet = load("res://scenes/shrines/bullet.tscn").instantiate()
	add_child(bullet)
	bullet.global_position = global_position
	bullet.target.x = randi_range(-1152, 1152)
	bullet.target.y = randi_range(-648, 648)
