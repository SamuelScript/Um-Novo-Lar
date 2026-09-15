class_name InventorySystem extends Node

signal equiped_placeable
signal out_of_placeable

enum EQUIP_SLOTS {HEAD,BODY,LEGS,FEET,HAND_L,HAND_R}
const EQUIP_SLOTS_LABEL = {
	EQUIP_SLOTS.HEAD : "Cabeça",
	EQUIP_SLOTS.BODY : "Corpo",
	EQUIP_SLOTS.LEGS : "Pernas",
	EQUIP_SLOTS.FEET : "Pés",
	EQUIP_SLOTS.HAND_L : "Mão esquerda",
	EQUIP_SLOTS.HAND_R : "Mão direita"
}
var iventario : Array
var primary_hand : EQUIP_SLOTS = EQUIP_SLOTS.HAND_L
var secundary_hand : EQUIP_SLOTS = EQUIP_SLOTS.HAND_R
var equiped_itens : Dictionary = {
	EQUIP_SLOTS.HEAD:null,
	EQUIP_SLOTS.BODY:null,
	EQUIP_SLOTS.LEGS:null,
	EQUIP_SLOTS.FEET:null,
	EQUIP_SLOTS.HAND_L:null,
	EQUIP_SLOTS.HAND_R:null
}

func get_inventory():
	return iventario

func store_item(item:Item):
	for slot in iventario:
		if slot == null :
			continue
		if slot.ref == item.ref:
			slot.add_quantity(item.get_quantity())
			return
	iventario.push_back(item)

func unstore_item(slot_id,qtd):
	var item : Item= iventario[slot_id]
	var qtd_storeged = item.get_quantity()
	if qtd_storeged >= qtd:
		qtd_storeged -= qtd
		item.set_quantity(qtd_storeged)
		if item.get_quantity() < 1:
			if is_equiped(slot_id) :
				unequip_item(get_slot_equiped(slot_id))
			iventario[slot_id] = null
			update_all_inventory()
		return true
	else:
		return false

func update_all_inventory():
	var slot_null = 0
	for slot_id in iventario.size():
		if iventario[slot_id] == null:
			slot_null += 1
			continue
		if slot_null < 1:
			continue
		if is_equiped(slot_id):
			var slot_ref = find_item_equiped_slot(slot_id)
			var new_slot = slot_id - slot_null
			equip_item(new_slot,slot_ref)
			move_to_empty_slot(slot_id,new_slot)
	iventario = iventario.filter(func(item):return item != null)

func move_to_empty_slot(old_slot,new_slot):
	iventario[new_slot] = iventario[old_slot]
	iventario[old_slot] = null

func update_slotref_equiped_item(equip_slot:InventorySystem.EQUIP_SLOTS,slot_ref):
	equiped_itens[equip_slot] = slot_ref

func find_item(item_ref):
	for i in iventario.size():
		if iventario[i] == null:
			continue
		if iventario[i].ref == item_ref:
			return i
	return -1

func find_item_equiped_slot(item_id):
	for s in equiped_itens.keys():
		if equiped_itens[s] == item_id:
			return s
	return null

#TODO: criar sistema de equipar itens
func equip_item(index,slot:EQUIP_SLOTS):
	equiped_itens[slot] = index
	if iventario[index].is_placeable() and slot == secundary_hand:
		equiped_placeable.emit()

func unequip_item(slot:EQUIP_SLOTS):
	equiped_itens[slot] = null

func has_item_quantity(item,qtd):
	for s in iventario:
		if s == null:
			continue
		if s.ref == item:
			return s.get_quantity() >= qtd
	return false

func is_equiped(index):
	for s in equiped_itens.keys():
		if equiped_itens[s] == index:
			return true
	return false

func get_slot_equiped(slot_id_item):
	for s in equiped_itens.keys():
		if equiped_itens[s] == slot_id_item:
			return s
	return null

func get_equipables_slots_item(slot_id:int):
	return iventario[slot_id].get_equipable_type()
	
#TODO: criar metodo de usar itens
func get_item_wield_on_left():
	return iventario[equiped_itens[EQUIP_SLOTS.HAND_L]]

func get_item_wield_on_right():
	return iventario[equiped_itens[EQUIP_SLOTS.HAND_R]]

func get_item_wearing_on_head():
	return iventario[equiped_itens[EQUIP_SLOTS.HEAD]]

func get_item_wearing_on_body():
	return iventario[equiped_itens[EQUIP_SLOTS.BODY]]

func get_item_wearing_on_FEET():
	return iventario[equiped_itens[EQUIP_SLOTS.FEET]]

func get_item_wearing_on_leg():
	return iventario[equiped_itens[EQUIP_SLOTS.LEGS]]

func get_item_equiped_on(slot:EQUIP_SLOTS):
	if equiped_itens[slot] == null:
		return null
	return iventario[equiped_itens[slot]]

func consum_item_on_hand(slot:EQUIP_SLOTS):
	if equiped_itens[slot] == null:
		return null
	var item = iventario[equiped_itens[slot]]
	if item.is_consumable():
		var effect = item.get_effect_by_consum()
		if unstore_item(equiped_itens[slot],1):
			return effect
		

func get_item_to_place_on_world():
	if equiped_itens[secundary_hand] == null:
		return null
	var item : Item = Item.create_item(iventario[equiped_itens[secundary_hand]].ref)
	unstore_item(equiped_itens[secundary_hand],1)
	if equiped_itens[secundary_hand] == null:
		out_of_placeable.emit()
	return item
