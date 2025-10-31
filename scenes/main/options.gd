extends Control

@onready var BrightnessOptions = $CanvasLayer/Brightness
@onready var Player = $ColorRect
@onready var PlayerLight = $PointLight2D
@onready var CanvasMod = $CanvasModulate

const SAVE_FILE_PATH = "user://options_save_file.save"

var options_dict = {
	"brightness" : 0.21,
	"volume_ambient" : 100
}


func _ready():
	$CanvasLayer/AmbientSoundSlider.hide()
	if FileAccess.file_exists(SAVE_FILE_PATH):
		load_options()
	BrightnessOptions.hide()
	$AdjustBrightness.hide()

func _on_escape_pressed():
	save_options()
	get_tree().change_scene_to_file("res://scenes/main/main_menu.tscn")

func _on_adjust_brightness_pressed():
	if BrightnessOptions.visible == false:
		BrightnessOptions.show()
		$AdjustBrightness.show()
	else:
		BrightnessOptions.hide()
		$AdjustBrightness.hide()

func _on_brightness_slider_value_changed(value):
	CanvasMod.color.v = remap(value, 0, 100, 0, 1)
	options_dict["brightness"] = CanvasMod.color.v
	
func save_options():
	var file = FileAccess.open(SAVE_FILE_PATH, FileAccess.WRITE)
	file.store_var(options_dict)
	file.close()
	
func load_options():
	var file = FileAccess.open(SAVE_FILE_PATH, FileAccess.READ)
	options_dict = file.get_var()
	$CanvasLayer/Brightness/BrightnessSlider.value = remap(options_dict["brightness"], 0, 1, 0, 100)
	CanvasMod.color.v = options_dict["brightness"]

func _on_sound_pressed():
	$AnimationPlayer.play("sound_options_slide")
	$AudioStreamPlayer.play()
