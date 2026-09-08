class_name DropRelations extends Node

const RELATIONS : Dictionary = {
	BlockDictionary.TREE : {
		'drops' : [{
			'item':ItemDictionary.WOOD,
			'min':1,
			'max':3
		}]
	},
	BlockDictionary.CAMPFIRE : {
		'drops' : [{
			'item':ItemDictionary.CAMPFiRE,
			'min':1,
			'max':0
		}]
	},
	BlockDictionary.FLOOR_WOODEN : {
		'drops':[{
			'item':ItemDictionary.FLOOR_WOODEN,
			'min':1,
			'max':0
		}]
	},
	BlockDictionary.WALL_WOODEN : {
		'drops':[{
			'item':ItemDictionary.WALL_WOODEN,
			'min':1,
			'max':0
		}]
	}
}
const TREE_DROP : Dictionary = {
	'source' : BlockDictionary.TREE,
	'drops' : [{
		'item':ItemDictionary.WOOD,
		'min':1,
		'max':3
		}]
}
const ROCK_DROP : Dictionary = {
	'source' : BlockDictionary.ROCK,
	'drops' : [{
		'item':ItemDictionary.STONE,
		'min':1,
		'max':3
		}]
}
const PINEAPPLE_DROP : Dictionary = {
	'source' : BlockDictionary.PINEAPPLE,
	'drops' : [{
		'item':ItemDictionary.PINEAPPLE,
		'min':1,
		'max':0
		}]
}
const CAMPFIRE : Dictionary = {
	'source': BlockDictionary.CAMPFIRE,
	'drops':[{
		'item':ItemDictionary.CAMPFiRE,
		'min':1,
		'max':0
	}]
}
const FLOOR_WOODEN : Dictionary = {
	'source': BlockDictionary.FLOOR_WOODEN,
	'drops':[{
		'item':ItemDictionary.FLOOR_WOODEN,
		'min':1,
		'max':0
	}]
}
