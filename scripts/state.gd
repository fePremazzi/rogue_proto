class_name Statee extends Node

## Stores a reference to the player tha this State belongs to
static var player : Player2


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# What happen when player enter state
func enter() -> void:
	pass

# what hasppens player exits the state
func exit() -> void:
	pass

# what happens during _process built-in update state
func process(_delta : float) -> Statee:
	return null
	
# what happens during _physics_process built-in update state
func physics(_delta: float) -> Statee:
	return null
