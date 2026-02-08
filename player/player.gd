extends CharacterBody2D

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var speed := 100.0
var slow_down_delta := 10.0
var is_facing_left := false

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
	
	if is_moving:
		is_facing_left = direction < 0.0
		sprite_2d.flip_h = is_facing_left
	
	if is_on_floor():
		if is_moving:
			animation_player.play("run")
		else:
			animation_player.play("idle")
	else:
		if velocity.y < 0.0:
			animation_player.play("jump")
		elif velocity.y > 0.0:
			animation_player.play("fall")
