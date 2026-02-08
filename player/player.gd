extends CharacterBody2D

var speed := 100.0
var slow_down_delta := 10.0

var jump_velocity := -300.0

func _physics_process(delta: float) -> void:
	if !is_on_floor():
		velocity += get_gravity() * delta
	
	if Input.is_action_just_pressed("jump"):
		if is_on_floor():
			velocity.y = jump_velocity
	
	var direction := Input.get_axis("move_left", "move_right")
	
	var is_moving := (direction < 0.0) || (direction > 0.0)
	
	if is_moving == true:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0.0, slow_down_delta)
	
	move_and_slide()
