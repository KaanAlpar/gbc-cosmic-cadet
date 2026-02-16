extends CharacterBody2D

@export var speed := 40.0
var direction := Vector2.UP

func _physics_process(_delta: float) -> void:
	velocity = direction * speed
	move_and_slide()

func _on_hit_box_died() -> void:
	Instancer.instance_scene_to_level(Instancer.explosion_effect_scene, global_position)
	queue_free()

func _on_hit_box_took_damage(_amount: float) -> void:
	pass # Replace with function body.
