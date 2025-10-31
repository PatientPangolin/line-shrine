extends Area2D

var rarity = 1

func _ready() -> void:
	if randi_range(0, 6) == 5:
		rarity = 2
		$Sprite2D.texture = load("res://assets/chest_rarity_2.png")
	else:
		rarity = 1
		$Sprite2D.texture = load("res://assets/chest.png")

func _on_area_entered(area: Area2D) -> void:
	if area.name == "Player":
		area.add_shards(randi_range(1 * rarity + ((rarity - 1) * 3), 10 * rarity + ((rarity - 1) * 5)))
		var particles = load("res://scenes/effects/break_particles.tscn").instantiate()
		particles.emitting = true
		get_parent().add_child(particles)
		particles.global_position = self.global_position

		queue_free()
