class_name PlayerState extends State

const IDLE = "Idle"
const RUNNING = "Run"
const ATTACK1 = "Atk1"

var player : Player2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await owner.ready
	player = owner as Player2
	assert(player != null, "The PlayerState state type must be used only in the player scene. It needs the owner to be a Player node.")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func update_cardinal_direction() -> void:
	var new_direction := Vector2.ZERO
	var direction = Input.get_vector("left", "right", "down", "up")
	if direction == Vector2.ZERO:
		return
		
	if direction.y == 0:
		new_direction = Vector2.LEFT if direction.x < 0 else Vector2.RIGHT
	elif direction.x == 0:
		new_direction = Vector2.DOWN if direction.y < 0 else Vector2.UP
		
	if new_direction == player.cardinal_direction:
		return
		
	player.cardinal_direction = new_direction
