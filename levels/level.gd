extends Node2D

@onready var player: Player = $Player
@onready var game_camera: Camera2D = $GameCamera

func _ready() -> void:
	player.remote_transform_2d.remote_path = game_camera.get_path()

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("quit"):
		get_tree().quit()
	elif Input.is_action_just_pressed("reset_game"):
		get_tree().reload_current_scene()
