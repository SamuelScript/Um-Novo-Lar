class_name Entity extends CharacterBody2D

const ENTITY_SCENE = preload("res://scenes/entities/Entity.tscn")
const HUMAN_IDLE_SPRITE = preload("res://assets/sprites/human.png")

static func create_entiy(is_player:bool):
	var entity = ENTITY_SCENE.instantiate()
	if is_player:
		entity.add_child(Camera2D.new())
		entity.get_node("Sprite2D").texture = HUMAN_IDLE_SPRITE
	return entity

func _physics_process(delta: float) -> void:
	var dir = Input.get_vector("ui_left","ui_right","ui_up","ui_down")
	velocity = dir.normalized()*200
	move_and_slide()
