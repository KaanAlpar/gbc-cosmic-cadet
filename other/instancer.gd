extends Node

var dust_effect_scene: PackedScene = preload("res://fx/dust_effect.tscn")

var laser_scene: PackedScene = preload("res://combat/laser.tscn")

func instance_scene_to_level(scene: PackedScene, pos: Vector2):
	var instance = scene.instantiate()
	instance.global_position = pos
	get_tree().current_scene.add_child(instance)
	return instance
