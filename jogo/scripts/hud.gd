class_name HUD extends CanvasLayer

@export var ui : CenterContainer
@export var inventory_ui : Inventory

func connect_to_player(player:Entity):
	var player_control : CharacterControl = player.get_controler_node()
	player_control.inventory_ui.connect(change_ui_visibility)

func change_ui_visibility(inventory):
	if ui.is_visible_in_tree():
		inventory_ui.hide_inventory()
		ui.hide()
	else:
		inventory_ui.show_inventory(inventory)
		ui.show()
