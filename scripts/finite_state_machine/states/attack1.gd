extends PlayerState

@onready var animation_player: AnimationPlayer = $"../../AnimationPlayer"
var attacking : bool = false

func enter(previous_state_path: String, data := {}) -> void:
	print("Entering attack1 state")
	player.velocity = Vector2.ZERO
	player.animation_player.play(ATTACK1.to_lower() + player.SEPARATOR + player.animation_direction())
	attacking = true
	animation_player.animation_finished.connect(EndAttacking)
	
func physics_update(_delta: float) -> void:
	update_cardinal_direction()
	player.move_and_slide()

	if !attacking:
		if player.velocity == Vector2.ZERO:
			finished.emit(IDLE)
		else:
			finished.emit(RUNNING)

func EndAttacking(_newAnimName : String) -> void:
	attacking = false

func exit() -> void:
	animation_player.animation_finished.disconnect(EndAttacking)
	
