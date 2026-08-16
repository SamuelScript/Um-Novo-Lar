class_name Block extends StaticBody2D

const BLOCK_SCENE = preload("res://scenes/blocks/Block.tscn")
const TREE_SPRITE = preload("res://assets/sprites/oaktree.png")
const ROCK_SPRITE = preload("res://assets/sprites/rock.png")
const PINEAPPLE_SPRITE = preload("res://assets/sprites/pineapple.png")

@export var sprite : Sprite2D

static func create_block(block_sprite,pos:Vector2=Vector2.ZERO):
	var block = BLOCK_SCENE.instantiate()
	block.get_node("Sprite2D").texture = block_sprite
	block.position = pos
	return block
