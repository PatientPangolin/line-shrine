extends Area2D

@onready var UI = $UI


# ============================== STATS ==============================

var max_speed = 200
var speed = 200
var hp = 6
var last_hp = 0 # Last hp for AOE

var shards = 0

var break_delay = 1

# ============================== STATES ==============================

var trail_disabled = false

# ============================== MOVEMENT AND INPUT==============================

var target = Vector2(0, 0) # Changed by game.gd on Click action


func _process(delta):
	if Input.is_action_just_pressed("Escape"):
		get_tree().paused = true
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		UI.show_escape_menu()
	if Input.is_action_pressed("Right"):
		target.x += speed * delta
	elif Input.is_action_pressed("Left"):
		target.x -= speed * delta
	if Input.is_action_pressed("Up"):
		target.y -= speed * delta
	elif Input.is_action_pressed("Down"):
		target.y += speed * delta
	var movement_vector = Vector2(target.x - position.x, target.y - position.y).normalized()

	position.x += movement_vector.x * delta * speed
	position.y += movement_vector.y * delta * speed

	#position.x = move_toward(position.x, target.x, delta * speed)
	#position.y = move_toward(position.y, target.y, delta * speed)
	position.x = clamp(position.x, 0, 1985)
	position.y = clamp(position.y, 0, 1985)

# ============================== AREA DETECTION ==============================

func _on_area_entered(area):
	if area.is_in_group("bullet"):
		area.queue_free()
		damage(1)
	if area.name == "AOE": # Aoe shrine
		match area.get_parent().type:
			0: # Slowness
				speed = 100
			1: # Invisible / Disablet trail
				hide()
				trail_disabled = true
			2: # One hp / Poison
				last_hp = hp
				hp = 1
				UI.update_health(hp)
				UI.get_node("HealthbarAnimation").play("fragile")
			3:
				# Darkness
				get_parent().modulate = Color(0.3, 0, 0.2, 0.8)
	elif area.name == "StompArea" and area.get_parent().get_parent().spread_finished == false: # Stomper shrine
		speed = 50
	elif area.name == "ChainHead":
		speed = 0
	elif area.name == "Blade":
		damage(1)

func _on_area_exited(area):
	if area.name == "AOE":
		match area.get_parent().type:
			0:
				speed = max_speed
			1:
				show()
				trail_disabled = false
			2:
				hp = last_hp
				UI.update_health(hp)
				UI.get_node("HealthbarAnimation").play("RESET")
			3:
				get_parent().modulate = Color(1, 1, 1, 1)
	elif area.name == "StompArea":
		speed = max_speed

# ============================== STATS FUNCTIONS ==============================

func damage(value):
	hp -= value
	UI.update_health(hp)
	$AnimationPlayer.play("hit")
	if hp <= 0:
		UI.show_death_menu()
		get_tree().paused = true

func add_shards(value):
	shards += value
	UI.update_shards(shards)

func _on_game_finish_reached():
	print("BObobo")
	$UI/AnimationPlayer.play("shake")
	UI.tagged = 0
	UI.get_node("CanvasLayer/TaggedCount").text = str(0)

func _on_game_start():
	UI.update_health(hp)

func fall():
	get_tree().paused = true
	$AnimationPlayer.play("fall")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "fall":
		UI.show_death_menu()
