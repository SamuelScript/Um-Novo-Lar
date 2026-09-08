extends Node2D

signal area_blocked
signal area_free

@export var texture_node : TextureRect
@export var effect_node : ColorRect
var effect_tween : Tween
var is_area_blocked : bool = false

func set_texture(texture):
	if texture == null:
		if effect_tween:
			effect_tween.kill()
	else:
		set_area_blocked(is_area_blocked)
	texture_node.texture = texture

func blink(alpha:float):
	if is_area_blocked :
		return Color(1.0,0.0,0.0,alpha)
	return Color(1.0,1.0,1.0,alpha)

func set_area_blocked(v:bool):
	is_area_blocked = v
	
	if effect_tween:
		effect_tween.kill()
	
	effect_tween = create_tween()
	effect_tween.set_loops()
	effect_tween.tween_property(effect_node,"color",blink(0.0),1.0)
	effect_tween.tween_property(effect_node,"color",blink(0.5),1.0)


func _on_body_entered(body: Node2D) -> void:
	set_area_blocked(true)
	area_blocked.emit()


func _on_body_exited(body: Node2D) -> void:
	set_area_blocked(false)
	area_free.emit()

func _on_area_exited(area: Area2D) -> void:
	set_area_blocked(false)
	area_free.emit()


func _on_area_entered(area: Area2D) -> void:
	set_area_blocked(true)
	area_blocked.emit()
