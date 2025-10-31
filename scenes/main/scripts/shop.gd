extends Control

# ==================== PLAYER ====================

@onready var Player = get_parent().get_node("Player")
var shards = 0

#==================== NODES ====================

@onready var PlayerShards = $CanvasLayer/PlayerShards
@onready var ShopTimer = $Timer
@onready var TimeRemaining = $CanvasLayer/TimeRemaining
@onready var Anim = $AnimationPlayer
@onready var Canvas = $CanvasLayer

#==================== SHOP ====================

const SPEED_PRICE = 30
const HEAL_PRICE = 10

# ==================== SETUP ====================

func _ready():
	update_shards_left()
	hide_animations()

func _on_start_delay_timeout():
	set_process(true)
	ShopTimer.start()
	update_shards_left()


func start(): # Called by game.gd (l.57)
	Canvas.show()
	$CanvasLayer/PlusSpeed.show()
	$CanvasLayer/Heal.show()
	# Player shards are only added up when the round starts, so a short delay is necessary to get the current number of player shards
	$StartDelay.start()

# ==================== PROCESSING ====================

func _process(delta):
	TimeRemaining.text = str(round(ShopTimer.time_left))

# ==================== INPUT AND SHOP SYSTEM ====================

# Close-Shop-Timer
func _on_timer_timeout():
	Canvas.hide()
	get_tree().paused = false

func _on_exit_pressed():
	Canvas.hide()
	get_tree().paused = false

func update_shards_left():
	shards = Player.shards
	PlayerShards.text = str(shards)

func hide_animations():
	pass
	#$CanvasLayer/PlusSpeed/Label.self_modulate = Color(0, 0, 0, 0)
	#$CanvasLayer/Heal/Label.self_modulate = Color(0, 0, 0, 0)

func _on_plus_speed_pressed():
	if shards - SPEED_PRICE >= 0:
		Anim.stop()
		Anim.play("speed_plus")

		Player.speed += 10
		Player.max_speed += 10
		Player.add_shards(-30)
		shards -= 30
		PlayerShards.text = str(shards)
		if Player.max_speed >= 400:
			$CanvasLayer/PlusSpeed.hide()

func _on_heal_pressed():
	if shards - HEAL_PRICE >= 0:
		var health = Player.hp
		if health + 1 <= 6:
			Anim.stop()
			Anim.play("heal")

			Player.hp += 1
			Player.UI.update_health(Player.hp)
			Player.add_shards(-10)
			shards -= 10
			PlayerShards.text = str(shards)
		elif health != 6:
			Player.hp = 6
			Player.UI.update_health(Player.hp)
			Player.add_shards(-10)
			shards -= 10
			PlayerShards.text = str(shards)
			$CanvasLayer/Heal.hide()


func _on_safer_path_pressed() -> void:
	if shards - 50 >= 0:
		Player.break_delay += 0.4
		Player.add_shards(-50)
		shards -= 50
		PlayerShards.text = str(shards)
