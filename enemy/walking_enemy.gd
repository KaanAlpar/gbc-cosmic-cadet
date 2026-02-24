extends CharacterBody2D

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var right_ray_down: RayCast2D = $RightRayDown
@onready var left_ray_down: RayCast2D = $LeftRayDown
@onready var right_ray: RayCast2D = $RightRay
@onready var left_ray: RayCast2D = $LeftRay
@onready var hit_box: HitBox = $HitBox

var speed := 30.0
var direction := -1.0

func _physics_process(delta: float) -> void:
	if !is_on_floor():
		velocity += get_gravity() * delta
	
	if !right_ray_down.is_colliding() || !left_ray_down.is_colliding():
		direction *= -1.0
	
	if right_ray.is_colliding() || left_ray.is_colliding():
		direction *= -1.0
	
	velocity.x = direction * speed
	
	move_and_slide()
	
	sprite_2d.flip_h = direction > 0.0

func _on_hit_box_died() -> void:
	Instancer.instance_scene_to_level(Instancer.explosion_effect_scene, global_position)
	AudioPlayer.play_sfx("explosion")
	queue_free()

func _on_hit_box_took_damage(_amount: float) -> void:
	AudioPlayer.play_sfx("hurt")
