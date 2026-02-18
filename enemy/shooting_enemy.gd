extends CharacterBody2D

@onready var sprite_2d: Sprite2D = $Sprite2D

@export var is_facing_left = true

func _ready() -> void:
	sprite_2d.flip_h = !is_facing_left

func _physics_process(delta: float) -> void:
	if !is_on_floor():
		velocity += get_gravity() * delta
	
	move_and_slide()

func _on_hit_box_died() -> void:
	Instancer.instance_scene_to_level(Instancer.explosion_effect_scene, global_position)
	queue_free()

func _on_hit_box_took_damage(_amount: float) -> void:
	pass # Replace with function body.
