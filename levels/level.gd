extends Node2D

@onready var player: Player = $Player
@onready var game_camera: Camera2D = $GameCamera
@onready var hud: Control = $UILayer/HUD

func _ready() -> void:
	player.remote_transform_2d.remote_path = game_camera.get_path()
	
	player.hp_changed.connect(_on_player_hp_changed)
	
	hud.set_hb_values(player.hit_box.max_hp, player.hit_box.hit_points)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("quit"):
		get_tree().quit()
	elif Input.is_action_just_pressed("reset_game"):
		get_tree().reload_current_scene()

func _on_player_hp_changed(max_hp: float, hp_left: float) -> void:
	hud.set_hb_values(max_hp, hp_left)
