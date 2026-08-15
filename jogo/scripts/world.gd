extends Node2D

@export var tilemap_node : TileMapLayer

func _ready() -> void:
	tilemap_node.add_child(Entity.create_entiy(true))
