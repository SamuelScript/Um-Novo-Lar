class_name BlockDictionary extends Node

const TREE = {
	'sprite_stage0':preload("res://assets/sprites/oaktree.png"),
	'sprite_stage1':preload("res://assets/sprites/stump.png"),
	'stages_max':2,
	'stages_spawn_start':0,
	'is_floor':false
}
const ROCK = {
	'sprite_stage0':preload("res://assets/sprites/rock.png"),
	'sprite_stage1':preload("res://assets/sprites/cracked_rock.png"),
	'stages_max':2,
	'stages_spawn_start':0,
	'is_floor':false
}
const PINEAPPLE = {
	'sprite_stage0':preload("res://assets/sprites/pineapple.png"),
	'sprite_stage1':preload("res://assets/sprites/pineapple_harvested.png"),
	'stages_max':2,
	'stages_spawn_start':0,
	'is_floor':false
}
const CAMPFIRE = {
	'sprite_stage0':preload("res://assets/sprites/campfire.png"),
	'stages_max':1,
	'stages_spawn_start':0,
	'is_floor':false
}
const FLOOR_WOODEN = {
	'sprite_stage0':preload("res://assets/sprites/wooden_floor.png"),
	'stages_max':1,
	'stages_spawn_start':0,
	'is_floor':true
}
const WALL_WOODEN = {
	'sprite_stage0':preload("res://assets/sprites/wooden_wall.png"),
	'stages_max':1,
	'stages_spawn_start':0,
	'is_floor':false
}
