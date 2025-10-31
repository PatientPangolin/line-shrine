extends Control

const LANGUAGES = ["en", "de"]

func _ready():
	pass
	# This resets the save files
	#DirAccess.remove_absolute("user://ancient_fire.save")
	#DirAccess.remove_absolute("user://ancient_fire_total.save")

func _on_play_pressed():
	get_tree().change_scene_to_file("res://scenes/ui/pre_game.tscn")

func _on_tutorial_pressed():
	get_tree().change_scene_to_file("res://scenes/main/tutorial.tscn")

func _on_options_pressed():
	get_tree().change_scene_to_file("res://scenes/main/options.tscn")


func _on_language_item_selected(index: int) -> void:
	TranslationServer.set_locale(LANGUAGES[index])
