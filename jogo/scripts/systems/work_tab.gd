class_name WorkCraft extends VBoxContainer

@export var confirm_craft : Button
@export var craft_options : OptionButton
@export var item_to_craft_info : RichTextLabel

var recipes : Array = []
var player_inventory : InventorySystem

func show_recipes(p_inv:InventorySystem):
	player_inventory = p_inv
	for index in ItemRecipeRelations.RECIPES.size():
		var cft = ItemRecipeRelations.RECIPES[index]
		craft_options.add_item(cft.item_crafted.nome)
		recipes.push_back(cft)
	verify_recipe(recipes[craft_options.selected])

func hide_recipes():
	craft_options.clear()

func _on_option_button_item_selected(index: int) -> void:
	var craft = recipes[index]
	verify_recipe(craft)

func verify_recipe(recipe):
	if has_materials(recipe.item_materials) :
		confirm_craft.disabled = false
	else:
		confirm_craft.disabled = true

func has_materials(recipe):
	for r in recipe:
		if !has_item_recipe(r):
			return false
	return true

func has_item_recipe(recipe_item):
	return player_inventory.has_item_quantity(recipe_item.item,recipe_item.qtd)

#TODO: Make craft
func _on_button_button_up() -> void:
	var recipe_result = recipes[craft_options.selected]
	if consum_materials(recipe_result.item_materials):
		var item_crafted : Item = Item.create_item(recipe_result.item_crafted)
		player_inventory.store_item(item_crafted)
		print(item_crafted.get_quantity())
	
	print(recipe_result.item_crafted.nome)

func consum_materials(recipe_materials):
	for m in recipe_materials:
		if not consum_from_inventory(m.item,m.qtd):
			return false
	return true

func consum_from_inventory(item,qtd):
	var item_on_slot = player_inventory.find_item(item)
	if item_on_slot == -1:
		return
	var unstored = player_inventory.unstore_item(item_on_slot,qtd)
	return unstored
