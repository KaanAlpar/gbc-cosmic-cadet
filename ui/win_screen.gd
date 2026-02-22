extends Control

func _ready() -> void:
	Fader.fade_out()

func _on_play_again_button_pressed() -> void:
	await Fader.fade_in()
	get_tree().change_scene_to_file("res://levels/level_1.tscn")

func _on_quit_button_pressed() -> void:
	get_tree().quit()
