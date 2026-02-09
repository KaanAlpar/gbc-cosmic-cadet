extends CharacterBody2D

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var speed := 100.0
var slow_down_delta := 10.0
var is_facing_left := false

var jump_velocity := -300.0
var double_jump_velocity := -250.0
var can_double_jump := true

var dust_effect_scene: PackedScene = preload("res://fx/dust_effect.tscn")

func _physics_process(delta: float) -> void:
	if !is_on_floor():
		velocity += get_gravity() * delta
	
	if Input.is_action_just_pressed("jump"):
		if is_on_floor():
			jump(jump_velocity)
		elif can_double_jump:
			jump(double_jump_velocity)
			can_double_jump = false
	
	var direction := Input.get_axis("move_left", "move_right")
	
	var is_moving := (direction < 0.0) || (direction > 0.0)
	
	if is_moving == true:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0.0, slow_down_delta)
	
	var was_on_floor = is_on_floor()
	
	move_and_slide()
	
	if !was_on_floor && is_on_floor():
		var dust_effect = dust_effect_scene.instantiate()
		dust_effect.global_position = global_position
		get_tree().current_scene.add_child(dust_effect)
	
	if is_on_floor() && !can_double_jump:
		can_double_jump = true
	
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

func jump(force: float) -> void:
	velocity.y = force
