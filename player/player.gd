extends CharacterBody2D

var jump_velocity := -300.0

func _physics_process(delta: float) -> void:
	if is_on_floor() == false:
		velocity += get_gravity() * delta
	
	if Input.is_action_just_pressed("jump"):
		if is_on_floor() == true:
			velocity.y = jump_velocity
	
	move_and_slide()
