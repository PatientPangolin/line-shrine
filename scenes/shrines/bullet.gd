extends Area2D

var target : Vector2
var speed = 250

func _ready():
	pass

func _process(delta):
	look_at(target)
	var movement_vector = Vector2(target.x - position.x, target.y - position.y)
	position.x += movement_vector.x * delta * (1/position.distance_to(target)) * speed
	position.y += movement_vector.y * delta * (1/position.distance_to(target)) * speed
	if movement_vector.length() < 4:
		queue_free()
