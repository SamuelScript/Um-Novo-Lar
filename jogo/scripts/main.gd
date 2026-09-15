extends Node2D

@export var world : World
@export var hud : HUD

func _ready() -> void:
	world._init_world()

func _on_restart_game():
	hud.hide_game_over_ui()
	world.respawn_player()
