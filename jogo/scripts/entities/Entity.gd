class_name Entity extends CharacterBody2D

const ENTITY_SCENE = preload("res://scenes/entities/Entity.tscn")
const HUMAN_IDLE_SPRITE = preload("res://assets/sprites/human.png")

@export var status_component : Status
@export var control_component : CharacterControl
@export var inventory_component : InventorySystem
@export var ray_cast : RayCast2D



var last_dir : Vector2 = Vector2.ZERO
var dir

func _ready() -> void:
	control_component.hitted_on.connect(_on_target_hitted)
	control_component.placed_on.connect(_on_place_block)
	status_component.status_full.connect(_on_status_full)
	status_component.status_zero.connect(_on_status_zero)

static func create_entiy(is_player:bool):
	var entity = ENTITY_SCENE.instantiate()
	if is_player:
		var camera : Camera2D = Camera2D.new()
		entity.add_child(camera)
		entity.get_node("Sprite2D").texture = HUMAN_IDLE_SPRITE
		camera.set_limit(Side.SIDE_TOP,(-1)*(GameEnviroment.game_window_size.y/2))
		camera.set_limit(Side.SIDE_BOTTOM,(GameEnviroment.game_window_size.y/2))
		camera.set_limit(Side.SIDE_LEFT,(-1)*(GameEnviroment.game_window_size.x/2))
		camera.set_limit(Side.SIDE_RIGHT,(GameEnviroment.game_window_size.x/2))
	return entity

func _physics_process(delta: float) -> void:
	update_direction()
	control_component.get_action()
	update_velocity(200)
	move_and_slide()

func update_direction():
	if last_dir != dir and dir != Vector2.ZERO and dir != null:
		last_dir = dir
	dir = control_component.get_dir()
	ray_cast.target_position = last_dir*24

func update_velocity(speed):
	velocity = get_direction().normalized()*speed

#TODO: bloco recuperado encerrar qualquer tipo de timer de heal
func _on_status_full(stts):
	pass

#TODO: vida zerada, objeto de jogo deve morrer/quebrar
func _on_status_zero(stts):
	pass

func _on_target_hitted():
	var target_hitted = ray_cast.get_collider()
	if target_hitted == null:
		return
	if target_hitted.has_method("apply_hit"):
		target_hitted.apply_hit(get_damage())

func _on_place_block():
	var block_item = inventory_component.get_item_to_place_on_world()
	var target_position = self.position
	target_position.x += ray_cast.target_position.x
	target_position.y += ray_cast.target_position.y
	var block_ref = PlaceableRelations.RELATIONS[block_item.ref].placeable
	var block = Block.create_block(block_ref,target_position,DropRelations.RELATIONS[block_ref])
	get_parent().add_child(block)

#TODO: fazer iventário para receber e exibir itens
func store_item(item:Item):
	inventory_component.store_item(item)

func get_damage():
	var dmg = randi()%status_component.get_status_max(Status.DANO_FISICO) + status_component.get_status_current(Status.DANO_FISICO)
	var tool = inventory_component.get_item_equiped_on(InventorySystem.EQUIP_SLOTS.HAND_L)
	if tool == null:
		return dmg
	return dmg + tool.get_damage()

func get_direction():
	if dir.x != 0:
		dir.x = dir.x/abs(dir.x)
	if dir.y != 0:
		dir.y = dir.y/abs(dir.y)
	return dir

func get_controler_node():
	return control_component

func get_inventario_node():
	return inventory_component

func get_inventario():
	return inventory_component.get_inventory()
