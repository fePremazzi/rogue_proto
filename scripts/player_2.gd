class_name Player2 extends CharacterBody2D

const SPEED = 130.0
const SEPARATOR = "_"
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sprite_2d: Sprite2D = $Sprite2D

var cardinal_direction : Vector2 = Vector2.DOWN
var direction : Vector2 = Vector2.ZERO
var state : String = "idle"

#func _process(delta: float) -> void:
	#pass
	#direction.x = Input.get_axis("left", "right")
	#direction.y = Input.get_axis("up", "down")
	#
	#if direction:
		#velocity = direction * SPEED
	#else:
		#velocity.x = move_toward(velocity.x, 0, SPEED)
		#velocity.y = move_toward(velocity.y, 0, SPEED)
	#
	#if set_state() || set_direction():
		#update_animation()
	#
#func set_direction() -> bool:
	#var new_direction : Vector2 = cardinal_direction
	#
	#if direction == Vector2.ZERO:
		#return false
		#
	#if direction.y == 0:
		#new_direction = Vector2.LEFT if direction.x < 0 else Vector2.RIGHT
	#elif direction.x == 0:
		#new_direction = Vector2.UP if direction.y < 0 else Vector2.DOWN
		#
	#if new_direction == cardinal_direction:
		#return false
		#
	#cardinal_direction = new_direction
	## flip sprite if needed
	#return true
	#
#func set_state() -> bool:
	#var new_state : String = "idle" if direction == Vector2.ZERO else "run"
	#
	#if new_state == state:
		#return false
		#
	#state = new_state
	#return true
	#
#func update_animation() -> void:
	#animation_player.play(state + SEPARATOR + animation_direction())
	#
func animation_direction() -> String:
	match cardinal_direction:
		Vector2.DOWN:
			return "down"
		Vector2.UP:
			return "up"
		Vector2.RIGHT:
			return "right"
		Vector2.LEFT:
			return "left"
		
	return "down"
#
#
#func _physics_process(delta: float) -> void:
	#pass
	#move_and_slide()
