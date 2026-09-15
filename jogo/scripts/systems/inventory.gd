class_name Inventory extends HBoxContainer

const EQUIP_RELATIONS = {
	ItemDictionary.SLOTS_EQUIPABLE.ALL : InventorySystem.EQUIP_SLOTS,
	ItemDictionary.SLOTS_EQUIPABLE.ARMOR : [InventorySystem.EQUIP_SLOTS.BODY],
	ItemDictionary.SLOTS_EQUIPABLE.LEGS : [InventorySystem.EQUIP_SLOTS.LEGS],
	ItemDictionary.SLOTS_EQUIPABLE.HANDS : [InventorySystem.EQUIP_SLOTS.HAND_L,InventorySystem.EQUIP_SLOTS.HAND_R],
	ItemDictionary.SLOTS_EQUIPABLE.FEETS : [InventorySystem.EQUIP_SLOTS.FEET],
	ItemDictionary.SLOTS_EQUIPABLE.HEAD : [InventorySystem.EQUIP_SLOTS.HEAD]
}

const INVENTORY_SLOT = preload("res://scenes/systems/InventorySlot.tscn")

@export var item_selected_sprite : TextureRect
@export var item_name : Label
@export var item_slots_equipable : OptionButton
@export var item_description : RichTextLabel
@export var inventory_list : VBoxContainer

var slot_selected : InventorySlot
var slot_selected_equipable : Dictionary
var inventory_comp : InventorySystem

func show_inventory(inventory):
	var count = -1
	var slot : InventorySlot
	inventory_comp = inventory
	var inventory_itens = inventory.get_inventory()
	for item in inventory_itens:
		count = count + 1
		if item == null:
			continue
		slot = INVENTORY_SLOT.instantiate()
		slot.show_item(item.get_nome(),item.get_quantity(),inventory_comp.is_equiped(count))
		slot.selected_slot.connect(change_slot_selected)
		slot.set_slot_id(count)
		inventory_list.add_child(slot)

func hide_inventory():
	for slot in inventory_list.get_children():
		slot.queue_free()

func change_slot_selected(new_slot:InventorySlot):
	print(new_slot)
	if slot_selected != null:
		slot_selected.reset_state()
	slot_selected = new_slot
	list_equipable_slots_item(inventory_comp.get_equipables_slots_item(slot_selected.get_slot_id()))

func list_equipable_slots_item(item_equip_type : ItemDictionary.SLOTS_EQUIPABLE):
	item_slots_equipable.clear()
	item_slots_equipable.add_item("-- none --")
	for k : InventorySystem.EQUIP_SLOTS in EQUIP_RELATIONS[item_equip_type]:
		slot_selected_equipable[InventorySystem.EQUIP_SLOTS_LABEL[k]] = k
		item_slots_equipable.add_item(InventorySystem.EQUIP_SLOTS_LABEL[k])

#TODO: Logica de equipamentos
func _on_slots_equipable_item_selected(index: int) -> void:
	if slot_selected == null:
		return
	var item_text = item_slots_equipable.get_item_text(index)
	#var slot_id = inventory_list.get_children().find(slot_selected)
	if item_text == "-- none --" :
		var equipable_slot = inventory_comp.find_item_equiped_slot(slot_selected.get_slot_id())
		inventory_comp.unequip_item(equipable_slot)
		return
	inventory_comp.equip_item(slot_selected.get_slot_id(),slot_selected_equipable[item_text])
