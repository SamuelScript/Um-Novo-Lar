class_name InventorySlot extends Label

signal selected_slot(slot)
signal state_changed

@export var effect_selected : ColorRect
@export var effect_equiped : ColorRect

enum SLOT_STATES {DEFAULT,SELECTED,EQUIPED}

var slot_state : SLOT_STATES = SLOT_STATES.DEFAULT
var is_equiped : bool = false
var slot_id : int

func show_item(item_name,item_quantity,item_equiped:bool=false):
	self.text = item_name + " (x"+str(item_quantity)+")"
	if item_equiped :
		is_equiped = item_equiped
		change_slot_state(SLOT_STATES.EQUIPED)
		active_effect_equiped()

func change_slot_state(to_state:SLOT_STATES):
	slot_state = to_state
	state_changed.emit()

func _on_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.pressed:
			if not effect_selected.is_visible_in_tree():
				active_effect_selected()
				change_slot_state(SLOT_STATES.SELECTED)
				selected_slot.emit(self)

func set_slot_id(id:int):
	self.slot_id = id

func get_slot_id():
	return slot_id

func reset_state():
	if is_equiped :
		active_effect_equiped()
		change_slot_state(SLOT_STATES.EQUIPED)
	else:
		deactive_all_effects()
		change_slot_state(SLOT_STATES.DEFAULT)

func active_effect_equiped():
	effect_equiped.show()
	effect_selected.hide()

func active_effect_selected():
	effect_equiped.hide()
	effect_selected.show()

func deactive_all_effects():
	effect_equiped.hide()
	effect_selected.hide()
