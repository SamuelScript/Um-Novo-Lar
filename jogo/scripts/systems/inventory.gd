class_name Inventory extends HBoxContainer

const INVENTORY_SLOT = preload("res://scenes/systems/InventorySlot.tscn")
@export var inventory_list : VBoxContainer

func show_inventory(inventory):
	var slot : InventorySlot
	for item in inventory:
		slot = InventorySlot.new()
		slot.show_item(item.get_nome(),item.get_quantity())
		inventory_list.add_child(slot)

func hide_inventory():
	for slot in inventory_list.get_children():
		slot.queue_free()
