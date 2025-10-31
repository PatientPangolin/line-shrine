extends Area2D

var movement_vector = Vector2(0, 0)
var speed = 200

func _process(delta: float) -> void:
	position.x += movement_vector.x * speed * delta
	position.y += movement_vector.y * speed * delta

func _on_timer_timeout() -> void:
	movement_vector = Vector2(randf_range(-1, 1), randf_range(-1, 1))
	look_at(global_position + movement_vector)
	$Timer.wait_time = randi_range(1, 10)
	$Timer.start()


func _on_area_entered(area: Area2D) -> void:
	if area.name == "Player":
		area.damage(1)
		queue_free()


func _on_lifespan_timeout() -> void:
	queue_free()
