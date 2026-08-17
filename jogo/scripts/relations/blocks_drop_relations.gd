class_name DropRelations extends Node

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
