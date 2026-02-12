extends CharacterBody2D

@onready var sprite_2d: Sprite2D = $Sprite2D

var speed := 30.0
var direction := -1.0

func _physics_process(delta: float) -> void:
	if !is_on_floor():
		velocity += get_gravity() * delta
	
	velocity.x = direction * speed
	
	move_and_slide()
	
	sprite_2d.flip_h = direction > 0.0
