class_name Block extends StaticBody2D

const BLOCK_SCENE = preload("res://scenes/blocks/Block.tscn")

@export var status_component : Status

var ref : Dictionary = {
	'drop':null
}

func _ready() -> void:
	status_component.status_changed.connect(_on_status_changed)
	status_component.status_full.connect(_on_status_full)
	status_component.status_zero.connect(_on_status_zero)

static func create_block(block_ref,pos:Vector2=Vector2.ZERO,drop_ref=null):
	var block = BLOCK_SCENE.instantiate()
	block.get_node("Sprite2D").texture = block_ref.sprite_src
	block.ref.drop = drop_ref
	block.position = pos
	return block

func apply_hit(hit_dmg):
	status_component.change_status(Status.VIDA,-hit_dmg)

#TODO: bloco recuperado encerrar qualquer tipo de timer de heal
func _on_status_full(stts):
	pass

#TODO: vida zerada, objeto de jogo deve morrer/quebrar
func _on_status_zero(stts):
	if ref.drop != null:
		for d in ref.drop.drops:
			var item = Item.create_item(d.item,self.position)
			var qtd = d.min
			if d.max != 0:
				qtd += randi()%d.max
			item.set_quantity(qtd)
			get_parent().add_child(item)
	queue_free()

func _on_status_changed(is_buff):
	print("IS ", "healed" if is_buff else "hitted")
