extends Node

@onready var sfx_player_container: Node = $SFXPlayerContainer

var sfx_players := []

func _ready() -> void:
	sfx_players = sfx_player_container.get_children()
