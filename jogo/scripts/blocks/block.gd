class_name Block extends StaticBody2D

const BLOCK_SCENE = preload("res://scenes/blocks/Block.tscn")

@export var status_component : Status
@export var visual_state_compoent : VisualState
@export var sprite : Sprite2D

var ref : Dictionary = {
	'drop':null,
	'block':null
}

func _ready() -> void:
	status_component.status_changed.connect(_on_status_changed)
	status_component.status_full.connect(_on_status_full)
	status_component.status_zero.connect(_on_status_zero)

static func create_block(block_ref,pos:Vector2=Vector2.ZERO,drop_ref=null):
	var block = BLOCK_SCENE.instantiate()
	block.get_node("Sprite2D").texture = Block.get_sprite_stage(block_ref.stages_spawn_start,block_ref)
	block.get_node("Components/VisualStateComponent").set_state_start(block_ref.stages_spawn_start)
	block.get_node("Components/VisualStateComponent").set_state_end(block_ref.stages_max-1)
	block.ref.block = block_ref
	block.ref.drop = drop_ref
	block.position = pos
	if block_ref.is_floor:
		print("is_floor")
		block.collision_layer = 2
		block.z_index = 0
	return block

static func get_sprite_stage(stage:int,ref):
	var sprite_key = "sprite_stage" + str(stage)
	return ref[sprite_key]

func apply_hit(hit_dmg):
	status_component.change_status(Status.VIDA,-hit_dmg)

#TODO: bloco recuperado encerrar qualquer tipo de timer de heal
func _on_status_full(stts):
	pass

#TODO: vida zerada, objeto de jogo deve morrer/quebrar
func _on_status_zero(stts):
	if ref.drop != null:
		for d in ref.drop.drops:
			var pos : Vector2 = self.position
			pos.x += (randi()%3 - 1)*8
			pos.y += (randi()%3 - 1)*8
			var item = Item.create_item(d.item,pos)
			var qtd = d.min
			if d.max != 0:
				qtd += randi()%d.max
			item.set_quantity(qtd)
			get_parent().add_child(item)
	if not visual_state_compoent.is_state_final():
		visual_state_compoent.change_state(true)
		status_component.recover_status_full(Status.VIDA)
		sprite.texture = Block.get_sprite_stage(visual_state_compoent.get_current_state(),ref.block)
	else:
		queue_free()

#TODO: Definir estágios da fonte de recursos e criar lógica de atualização 
func _on_status_changed(is_buff):
	pass
