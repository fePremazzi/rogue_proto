class_name Player extends CharacterBody2D

var cardinal_direction : Vector2 = Vector2.DOWN
const SPEED = 120.0
const JUMP_VELOCITY = -400.0
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Character does not jump
	# Handle jump.
	#if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		#velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	var y_direction := Input.get_axis("up", "down")
	
	
	if direction == 0 and y_direction == 0:
		match cardinal_direction:
			Vector2.DOWN:
				animated_sprite_2d.play("idle_down")
			Vector2.UP:
				animated_sprite_2d.play("idle_up")
			Vector2.RIGHT:
				animated_sprite_2d.play("idle_right")
			Vector2.LEFT:
				animated_sprite_2d.play("idle_left")
	
	if direction > 0:
		cardinal_direction = Vector2.RIGHT
		animated_sprite_2d.play("run_right")
	elif direction < 0:
		cardinal_direction = Vector2.LEFT
		animated_sprite_2d.play("run_left")
		
	if y_direction > 0:
		cardinal_direction = Vector2.DOWN
		animated_sprite_2d.play("run_down")
	elif y_direction < 0:
		cardinal_direction = Vector2.UP
		animated_sprite_2d.play("run_up")
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	if y_direction:
		velocity.y = y_direction * SPEED
	else:
		velocity.y = move_toward(velocity.y, 0, SPEED)

	move_and_slide()
