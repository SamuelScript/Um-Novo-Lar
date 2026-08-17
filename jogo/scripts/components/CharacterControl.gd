class_name CharacterControl extends Node

signal hitted_on()
signal inventory_ui(inventory)

func get_dir():
	var dir = Input.get_vector("left","right","up","down")
	return dir

func get_action():
	if Input.is_action_just_pressed("hit") :
		hitted_on.emit()

func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if Input.is_action_just_pressed("open_ui"):
			inventory_ui.emit(get_parent().get_parent().iventario)
