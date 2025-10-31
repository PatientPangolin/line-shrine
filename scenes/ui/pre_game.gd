extends Control

var stage_selected = 1
var ancient_fire_total = 0

func _ready():
	load_ancient_fire_from_game()
	$AnimationPlayer.play("startup")

func _on_stage_plus_pressed():
	stage_selected += 1
	$StageCount.text = str(stage_selected)

func _on_stage_minus_pressed():
	if stage_selected > 1:
		stage_selected -= 1
		$StageCount.text = str(stage_selected)

func save_stage():
	var file = FileAccess.open("user://stage_selected.save", FileAccess.WRITE)
	file.store_var(stage_selected)
	file.close()

func _on_play_pressed():
	save_stage()
	get_tree().change_scene_to_file("res://scenes/main/game.tscn")

func load_ancient_fire_from_game():
	if FileAccess.file_exists("user://ancient_fire.save"):
		var file = FileAccess.open("user://ancient_fire.save", FileAccess.READ)
		ancient_fire_total += file.get_var()
		$Highscore.text = str(ancient_fire_total)
		file.close()
	else:
		ancient_fire_total = 0
		$Highscore.text = str(ancient_fire_total)
	#var file2 = FileAccess.open("user://ancient_fire_total.save", FileAccess.WRITE)
#	file2.store_var(ancient_fire_total)
	#file2.close()


func _on_return_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main/main_menu.tscn")
