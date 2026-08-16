class_name Entity extends CharacterBody2D

const ENTITY_SCENE = preload("res://scenes/entities/Entity.tscn")
const HUMAN_IDLE_SPRITE = preload("res://assets/sprites/human.png")

static func create_entiy(is_player:bool):
	var entity = ENTITY_SCENE.instantiate()
	if is_player:
		var camera : Camera2D = Camera2D.new()
		entity.add_child(camera)
		entity.get_node("Sprite2D").texture = HUMAN_IDLE_SPRITE
		print(entity.get_children())
		camera.set_limit(Side.SIDE_TOP,(-1)*(GameEnviroment.game_window_size.y/2))
		camera.set_limit(Side.SIDE_BOTTOM,(GameEnviroment.game_window_size.y/2))
		camera.set_limit(Side.SIDE_LEFT,(-1)*(GameEnviroment.game_window_size.x/2))
		camera.set_limit(Side.SIDE_RIGHT,(GameEnviroment.game_window_size.x/2))
	return entity

func _physics_process(delta: float) -> void:
	var dir = Input.get_vector("ui_left","ui_right","ui_up","ui_down")
	velocity = dir.normalized()*200
	move_and_slide()
