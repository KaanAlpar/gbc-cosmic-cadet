extends Node

@onready var sfx_player_container: Node = $SFXPlayerContainer

var sfx_players := []

var sounds := {
	"explosion": preload("res://assets/audio/Explosion.wav"),
	"hurt": preload("res://assets/audio/hurt_sound.wav"),
	"land": preload("res://assets/audio/land.wav"),
	"laser_shoot": preload("res://assets/audio/Laser_Shoot.wav"),
	"pick": preload("res://assets/audio/pick-important.wav"),
	"shock": preload("res://assets/audio/shock.wav")
}

func _ready() -> void:
	sfx_players = sfx_player_container.get_children()

func play_sfx(sfx_name: String) -> void:
	var sfx_to_use = sounds[sfx_name]
	
	var sfx_player: AudioStreamPlayer = sfx_players.pick_random()
	
	sfx_player.stream = sfx_to_use
	sfx_player.play()
