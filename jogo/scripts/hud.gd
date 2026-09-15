class_name HUD extends CanvasLayer

@export var ui : CenterContainer
@export var tabs : TabContainer
@export var inventory_ui : Inventory
@export var workcraft : WorkCraft
@export var game_over_ui : ColorRect
var player : Entity
var last_tab : int

func connect_to_player(e:Entity):
	player = e
	player.death.connect(_on_death_player)
	var player_control : CharacterControl = e.get_controler_node()
	player_control.open_ui.connect(change_ui_visibility)

func get_content_tab(tab_index):
	return tabs.get_child(tabs.current_tab).get_child(0)

func change_ui_visibility():
	if ui.is_visible_in_tree():
		if get_content_tab(tabs.current_tab) is Inventory:
			inventory_ui.hide_inventory()
		elif get_content_tab(tabs.current_tab) is WorkCraft:
			workcraft.hide_recipes()
		ui.hide()
	else:
		if get_content_tab(tabs.current_tab) is Inventory:
			inventory_ui.show_inventory(player.get_inventario_node())
		elif get_content_tab(tabs.current_tab) is WorkCraft:
			workcraft.show_recipes(player.get_inventario_node())
		ui.show()
		

func _on_tab_container_tab_changed(tab: int) -> void:
	if player == null :
		return
	if inventory_ui.is_visible_in_tree() and last_tab != tab:
		inventory_ui.hide_inventory()
	if workcraft.is_visible_in_tree() and last_tab != tab:
		workcraft.hide_recipes()
	if get_content_tab(tab) is Inventory:
		last_tab = tab
		inventory_ui.show_inventory(player.get_inventario_node())
	elif get_content_tab(tab) is WorkCraft:
		last_tab = tab
		workcraft.show_recipes(player.get_inventario_node())

func _on_death_player():
	player._on_death()
	game_over_ui.show()

func hide_game_over_ui():
	game_over_ui.hide()
