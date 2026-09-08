class_name ItemDictionary extends Node

enum SLOTS_EQUIPABLE {ALL,ACCESSORY,ARMOR,HEAD,HANDS,ARMS,FEETS,LEGS}

const WOOD = {
	'nome':"Madeira",
	'sprite_src': preload("res://assets/sprites/wood.png"),
	'equipable': SLOTS_EQUIPABLE.HANDS,
	'status':{'damage':1}
}
const STONE = {
	'nome':"Pedra",
	'sprite_src': preload("res://assets/sprites/stone.png"),
	'equipable': SLOTS_EQUIPABLE.HANDS,
	'status':{'damage':1}
}
const PINEAPPLE = {
	'nome':"Abacaxi",
	'sprite_src': preload("res://assets/sprites/pineapple_drop.png"),
	'equipable': SLOTS_EQUIPABLE.HANDS,
	'status':{'damage':1}
}
const PLANK = {
	'nome':"Tábua",
	'sprite_src':preload("res://assets/sprites/plank.png"),
	'equipable': SLOTS_EQUIPABLE.HANDS,
	'status':{'damage':1}
}
const PICKAXE_HEAD_WOODEN  = {
	'nome':"Cabeça de Picareta",
	'sprite_src':preload("res://assets/sprites/pickaxe_head_wooden.png"),
	'equipable': SLOTS_EQUIPABLE.HANDS,
	'status':{'damage':1}
}
const AXE_HEAD_WOODEN = {
	'nome':"Cabeça de Machado",
	'sprite_src':preload("res://assets/sprites/axe_head_wooden.png"),
	'equipable': SLOTS_EQUIPABLE.HANDS,
	'status':{'damage':1}
}
const STICK_WOODEN = {
	'nome':"Cabo de Madeira",
	'sprite_src':preload("res://assets/sprites/stick_wooden.png"),
	'equipable': SLOTS_EQUIPABLE.HANDS,
	'status':{'damage':1}
}
const AXE_WOODEN = {
	'nome':"Machado de Madeira",
	'sprite_src':preload("res://assets/sprites/axe_wooden.png"),
	'equipable': SLOTS_EQUIPABLE.HANDS,
	'status':{'damage':5}
}
const PICKAXE_WOODEN = {
	'nome':"Picareta de Madeira",
	'sprite_src':preload("res://assets/sprites/pickaxe_wooden.png"),
	'equipable': SLOTS_EQUIPABLE.HANDS,
	'status':{'damage':3}
}
const CAMPFiRE = {
	'nome':"Fogueira",
	'sprite_src':preload("res://assets/sprites/campfire.png"),
	'equipable': SLOTS_EQUIPABLE.HANDS,
	'status':{'damage':1}
}
const FLOOR_WOODEN = {
	'nome':"Piso de madeira",
	'sprite_src':preload("res://assets/sprites/wooden_floor.png"),
	'equipable':SLOTS_EQUIPABLE.HANDS,
	'status':{'damage':1}
}
const WALL_WOODEN = {
	'nome':"Muro de madeira",
	'sprite_src':preload("res://assets/sprites/wooden_wall.png"),
	'equipable':SLOTS_EQUIPABLE.HANDS,
	'status':{'damage':1}
}
