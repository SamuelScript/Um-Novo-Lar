class_name World extends Node2D

@export var tilemap_node : TileMapLayer
@export var hud : CanvasLayer

func _ready() -> void:
	var player = Entity.create_entiy(true)
	hud.connect_to_player(player)
	tilemap_node.add_child(player)
	tilemap_node.add_child(Block.create_block(BlockDictionary.TREE,Vector2(randi()%100+50,randi()%100+50),DropRelations.TREE_DROP))
	tilemap_node.add_child(Block.create_block(BlockDictionary.ROCK,Vector2((-1)*(randi()%100+50),(-1)*(randi()%100+50)),DropRelations.ROCK_DROP))
	tilemap_node.add_child(Block.create_block(BlockDictionary.PINEAPPLE,Vector2((-1)*(randi()%100+50),(randi()%100+50)),DropRelations.PINEAPPLE_DROP))
