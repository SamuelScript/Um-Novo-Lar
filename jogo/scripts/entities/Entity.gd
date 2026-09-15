class_name Entity extends CharacterBody2D

signal death

const ENTITY_SCENE = preload("res://scenes/entities/Entity.tscn")
const HUMAN_IDLE_SPRITE = preload("res://assets/sprites/human.png")

@export var status_component : Status
@export var control_component : CharacterControl
@export var inventory_component : InventorySystem
@export var ray_cast : RayCast2D
@export var previa_placeable : Area2D
@export var on_targeted_effect : Control


var can_place : bool = true
var last_dir : Vector2 = Vector2.ZERO
var dir

func _ready() -> void:
	control_component.hitted_on.connect(_on_target_hitted)
	control_component.placed_on.connect(_on_place_block)
	control_component.use_item.connect(_on_using_item)
	status_component.status_full.connect(_on_status_full)
	status_component.status_zero.connect(_on_status_zero)
	inventory_component.equiped_placeable.connect(_on_placeable_equiped)
	inventory_component.out_of_placeable.connect(_on_out_of_placeable)
	previa_placeable.area_blocked.connect(_on_validate_area_placeable_blocked)
	previa_placeable.area_free.connect(_on_validate_area_placeable_free)
	#previa_placeable.input_event.connect(_on_validate_area_placeable)

static func create_entiy(is_player:bool):
	var entity = ENTITY_SCENE.instantiate()
	entity.z_index=2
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
	update_previa_placeable()

func update_velocity(speed):
	velocity = get_direction().normalized()*speed

func update_previa_placeable():
	previa_placeable.position = ray_cast.target_position

#TODO: bloco recuperado encerrar qualquer tipo de timer de heal
func _on_status_full(stts):
	pass

#TODO: vida zerada, objeto de jogo deve morrer/quebrar
func _on_status_zero(stts):
	if stts == Status.VIDA:
		death.emit()

func _on_target_hitted():
	var target_hitted = ray_cast.get_collider()
	if target_hitted == null:
		return
	if target_hitted.has_method("apply_hit"):
		target_hitted.apply_hit(get_damage())

func _on_place_block():
	if not can_place:
		return
	var block_item = inventory_component.get_item_to_place_on_world()
	if block_item == null:
		return
	if not PlaceableRelations.RELATIONS.keys().has(block_item.ref):
		return
	var target_position = self.position
	target_position.x += ray_cast.target_position.x
	target_position.y += ray_cast.target_position.y
	var block_ref = PlaceableRelations.RELATIONS[block_item.ref].placeable
	var block = Block.create_block(block_ref,target_position,DropRelations.RELATIONS[block_ref])
	get_parent().add_child(block)

#TODO: code use item
func _on_using_item():
	#var item = inventory_component.get_item_equiped_on(inventory_component.primary_hand)
	var effect = inventory_component.consum_item_on_hand(inventory_component.primary_hand)
	if effect == null:
		return
	for k in effect:
		var value = randi()%effect[k].max + effect[k].min
		status_component.change_status(k,value)

func _on_out_of_placeable():
	previa_placeable.hide()
	previa_placeable.set_texture(null)

func _on_placeable_equiped():
	previa_placeable.show()
	var item_on_hand = inventory_component.get_item_equiped_on(inventory_component.secundary_hand).ref
	previa_placeable.set_texture(item_on_hand.sprite_src)

func _on_validate_area_placeable_blocked():
	can_place = false

func _on_validate_area_placeable_free():
	can_place = true

func _on_death():
	self.queue_free()

#TODO: fazer iventário para receber e exibir itens
func store_item(item:Item):
	inventory_component.store_item(item)

func get_damage():
	var dmg = randi()%status_component.get_status_max(Status.DANO_FISICO) + status_component.get_status_current(Status.DANO_FISICO)
	var tool = inventory_component.get_item_equiped_on(inventory_component.primary_hand)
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
