extends CharacterBody2D

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var hurt_box: Area2D = $HurtBox

var speed := 100.0
var direction := Vector2.ZERO
var delete_time := 3.0

func _ready() -> void:
	hurt_box.damage_applied.connect(_on_hurt_box_damage_applied)
	hurt_box.body_entered.connect(_on_hurt_box_body_entered)

func _physics_process(_delta: float) -> void:
	velocity = direction * speed
	move_and_slide()

func launch(dir: Vector2, move_speed: float) -> void:
	direction = dir
	speed = move_speed
	
	if direction.x < 0.0:
		sprite_2d.flip_h = true
	
	get_tree().create_timer(delete_time).timeout.connect(queue_free)

func _on_hurt_box_damage_applied() -> void:
	Instancer.instance_scene_to_level(Instancer.projectile_hit_effect_scene, global_position)
	queue_free()

func _on_hurt_box_body_entered(_body: Node2D) -> void:
	Instancer.instance_scene_to_level(Instancer.projectile_hit_effect_scene, global_position)
	queue_free()
