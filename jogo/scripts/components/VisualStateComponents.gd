class_name VisualState extends Node

var state_final_up : int = 1
var state_final_down : int = 0
var current_state : int = 0

func set_state_start(stage:int):
	current_state = stage

func set_state_end(stage:int):
	state_final_up = stage

func get_current_state():
	return current_state

func change_state(next_stage:bool):
	if next_stage :
		current_state = clamp(current_state + 1,state_final_down,state_final_up)
	else:
		current_state = clamp(current_state - 1,state_final_down,state_final_up)

func is_state_final():
	return current_state == state_final_up
func is_state_initial():
	return current_state == state_final_down
