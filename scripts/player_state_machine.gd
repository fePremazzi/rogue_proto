class_name PlayerStateMachine extends Node

var state : Array[Statee]
var prev_state : Statee
var current_state : Statee


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	process_mode = Node.PROCESS_MODE_DISABLED
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	


func change_state(new_state: Statee) -> void:
	if new_state == null || new_state == prev_state:
		return
	
	if current_state:
		current_state.exit()
	
	prev_state = current_state
	current_state =  new_state
	current_state.enter()
