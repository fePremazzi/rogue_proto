extends PlayerState

func enter(previous_state_path: String, data := {}) -> void:
	print("Entering run state")
	player.animation_player.play(RUNNING.to_lower() + player.SEPARATOR + player.animation_direction())

func physics_update(delta: float) -> void:
	var input_direction_x := Input.get_axis("left", "right")
	var input_direction_y := Input.get_axis("up", "down")
	update_cardinal_direction()

	player.velocity.x = player.SPEED * input_direction_x
	player.velocity.y = player.SPEED * input_direction_y
	player.move_and_slide()

	if Input.is_action_pressed("attack"):
		finished.emit(ATTACK1)
	elif is_equal_approx(input_direction_x, 0.0) && is_equal_approx(input_direction_y, 0.0):
		finished.emit(IDLE)
