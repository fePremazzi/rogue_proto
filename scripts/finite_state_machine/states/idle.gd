extends PlayerState

func enter(previous_state_path: String, data := {}) -> void:
	print("Entering idle state")

	player.velocity.x = 0
	player.velocity.y = 0
	player.animation_player.play(IDLE.to_lower() + player.SEPARATOR + player.animation_direction())
	
func physics_update(_delta: float) -> void:
	update_cardinal_direction()
	player.move_and_slide()
	
	if Input.is_action_pressed("attack"):
		finished.emit(ATTACK1)
	elif Input.is_action_pressed("left") or Input.is_action_pressed("right") or Input.is_action_pressed("up") or Input.is_action_pressed("down"):
		finished.emit(RUNNING)
