extends Area2D

signal finish_reached

func _ready() -> void:
	toggle_orange_finish(false)

func _on_area_entered(area):
	if area.name == "Player":
		emit_signal("finish_reached")

func toggle_orange_finish(value : bool):
	if value == true:
		$ColorRect.color = Color("be7700")
		$PointLight2D.color = Color("be7700")
		rotation_degrees = 45
	else:
		$ColorRect.color = Color("87fbe9")
		$PointLight2D.color = Color("87fbe9")
		rotation_degrees = 0
