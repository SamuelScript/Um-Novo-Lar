class_name CharacterControl extends Node

signal hitted_on()
signal placed_on()
signal use_item()
signal open_ui()

func get_dir():
	var dir = Input.get_vector("left","right","up","down")
	return dir

func get_action():
	if Input.is_action_just_pressed("hit") :
		hitted_on.emit()
	if Input.is_action_just_pressed("place") :
		placed_on.emit()
	if Input.is_action_just_pressed("user_item") :
		use_item.emit()

func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if Input.is_action_just_pressed("open_ui"):
			open_ui.emit()
