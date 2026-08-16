extends Node2D

@export var tilemap_node : TileMapLayer

func _ready() -> void:
	tilemap_node.add_child(Entity.create_entiy(true))
	tilemap_node.add_child(Block.create_block(Block.TREE_SPRITE,Vector2(randi()%100+50,randi()%100+50)))
	tilemap_node.add_child(Block.create_block(Block.ROCK_SPRITE,Vector2((-1)*(randi()%100+50),(-1)*(randi()%100+50))))
	tilemap_node.add_child(Block.create_block(Block.PINEAPPLE_SPRITE,Vector2((-1)*(randi()%100+50),(randi()%100+50))))
