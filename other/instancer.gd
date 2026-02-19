extends Node

var dust_effect_scene: PackedScene = preload("res://fx/dust_effect.tscn")
var projectile_hit_effect_scene: PackedScene = preload("res://fx/projectile_hit_effect.tscn")
var explosion_effect_scene: PackedScene = preload("res://fx/explosion_effect.tscn")
var big_explosion_effect_scene: PackedScene = preload("res://fx/big_explosion_effect.tscn")
var item_pickup_effect_scene: PackedScene = preload("res://fx/item_pickup_effect.tscn")

var laser_scene: PackedScene = preload("res://combat/laser.tscn")
var fireball_scene: PackedScene = preload("res://combat/fire_ball.tscn")

func instance_scene_to_level(scene: PackedScene, pos: Vector2):
	var instance = scene.instantiate()
	instance.global_position = pos
	get_tree().current_scene.add_child(instance)
	return instance
