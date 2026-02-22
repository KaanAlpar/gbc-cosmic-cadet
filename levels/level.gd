extends Node2D

@onready var player: Player = $Player
@onready var game_camera: Camera2D = $GameCamera
@onready var hud: Control = $UILayer/HUD
@onready var respawn_timer: Timer = $RespawnTimer

func _ready() -> void:
	player.remote_transform_2d.remote_path = game_camera.get_path()
	
	player.hp_changed.connect(_on_player_hp_changed)
	player.item_collected.connect(_on_player_item_collected)
	player.died.connect(_on_player_died)
	
	hud.set_hb_values(player.hit_box.max_hp, player.hit_box.hit_points)
	
	respawn_timer.timeout.connect(_on_respawn_timer_timeout)
	
	Fader.fade_out(2.0)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("quit"):
		get_tree().quit()
	elif Input.is_action_just_pressed("reset_game"):
		get_tree().reload_current_scene()

func _on_player_hp_changed(max_hp: float, hp_left: float) -> void:
	hud.set_hb_values(max_hp, hp_left)

func _on_player_item_collected(item_name: String) -> void:
	match item_name:
		"gun_item":
			hud.gun_texture.visible = true
		"double_jump_item":
			hud.double_jump_texture.visible = true

func _on_player_died() -> void:
	respawn_timer.start()

func _on_respawn_timer_timeout() -> void:
	await Fader.fade_in()
	get_tree().reload_current_scene()
