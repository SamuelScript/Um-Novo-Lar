class_name Item extends Area2D

const ITEM_CLASS = preload("res://scenes/itens/Item.tscn")
const WOOD_SPRITE = preload("res://assets/sprites/wood.png")
const STONE_SPRITE = preload("res://assets/sprites/stone.png")
const PINEAPPLE_SPRITE = preload("res://assets/sprites/pineapple_drop.png")

var ref
var metadados : Dictionary = {
	'quantity' : 1
}

static func create_item(item_ref,pos:Vector2 = Vector2.ZERO):
	var item = ITEM_CLASS.instantiate()
	item.get_node("Sprite2D").texture = item_ref.sprite_src
	item.ref = item_ref
	item.position = pos
	return item

func _on_body_entered(body: Node2D) -> void:
	if body is Entity:
		get_parent().remove_child(self)
		self.get_node("CollisionShape2D").set_deferred("disabled",true)
		body.store_item(self)

func is_placeable():
	return PlaceableRelations.RELATIONS.keys().has(ref)

func set_quantity(qtd):
	metadados.quantity = qtd

func get_nome():
	return ref.nome

func get_quantity():
	return metadados.quantity

func get_equipable_type():
	return ref.equipable

func get_damage():
	return ref.status.damage

func add_quantity(qtd):
	metadados.quantity += qtd

func is_consumable():
	return ConsumableRelations.RELATIONS.keys().has(ref)

func get_effect_by_consum():
	return ConsumableRelations.RELATIONS[ref]
