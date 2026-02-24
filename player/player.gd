extends CharacterBody2D
class_name Player

signal hp_changed(max_hp: float, hp_left: float)
signal item_collected(item_name: String)
signal died

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var muzzle_right: Marker2D = $MuzzleRight
@onready var muzzle_left: Marker2D = $MuzzleLeft
@onready var shoot_cooldown: Timer = $ShootCooldown
@onready var hit_box: HitBox = $HitBox
@onready var animation_player_2: AnimationPlayer = $AnimationPlayer2
@onready var remote_transform_2d: RemoteTransform2D = $RemoteTransform2D

var speed := 100.0
var slow_down_delta := 10.0
var is_facing_left := false
var can_move := true

var jump_velocity := -300.0
var double_jump_velocity := -250.0
var can_double_jump := true

var is_shooting := false
var can_shoot := true
var laser_speed := 300.0
var invincibility_duration := 3.0

var is_gun_unlocked := false
var is_double_jump_unlocked := false

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("shoot") && is_gun_unlocked:
		if !is_shooting && is_on_floor() && can_shoot:
			is_shooting = true
			animation_player.play("shoot")

func _physics_process(delta: float) -> void:
	if !is_on_floor():
		velocity += get_gravity() * delta
	
	if Input.is_action_just_pressed("jump") && can_move:
		if is_on_floor():
			jump(jump_velocity)
		elif is_double_jump_unlocked && can_double_jump:
			jump(double_jump_velocity)
			can_double_jump = false
	
	var direction := Input.get_axis("move_left", "move_right")
	
	if is_shooting || !can_move:
		direction = 0.0
	
	var is_moving := (direction < 0.0) || (direction > 0.0)
	
	if is_moving == true:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0.0, slow_down_delta)
	
	var was_on_floor = is_on_floor()
	
	move_and_slide()
	
	if !was_on_floor && is_on_floor():
		Instancer.instance_scene_to_level(Instancer.dust_effect_scene, global_position)
		AudioPlayer.play_sfx("land")
	
	if is_double_jump_unlocked:
		if is_on_floor() && !can_double_jump:
			can_double_jump = true
	
	if is_moving:
		is_facing_left = direction < 0.0
		sprite_2d.flip_h = is_facing_left
	
	if !is_shooting:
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
	is_shooting = false

func shoot() -> void:
	var muzzle_pos = muzzle_left.global_position if is_facing_left else muzzle_right.global_position
	
	var laser = Instancer.instance_scene_to_level(Instancer.laser_scene, muzzle_pos)
	
	var laser_dir = Vector2.LEFT if is_facing_left else Vector2.RIGHT
	
	laser.launch(laser_dir, laser_speed)
	
	can_shoot = false
	is_shooting = Input.is_action_pressed("shoot")
	shoot_cooldown.start()
	
	AudioPlayer.play_sfx("laser_shoot")

func _on_shoot_cooldown_timeout() -> void:
	can_shoot = true
	
	if is_shooting && Input.is_action_pressed("shoot"):
		shoot()
	else:
		is_shooting = false

func _on_hit_box_died() -> void:
	Instancer.instance_scene_to_level(Instancer.big_explosion_effect_scene, global_position)
	AudioPlayer.play_sfx("explosion")
	hp_changed.emit(hit_box.max_hp, hit_box.hit_points)
	died.emit()
	queue_free()

func _on_hit_box_took_damage(_amount: float) -> void:
	hit_box.turn_invincible(invincibility_duration)
	animation_player_2.play("hurt")
	AudioPlayer.play_sfx("hurt")
	hp_changed.emit(hit_box.max_hp, hit_box.hit_points)

func _on_hit_box_invincibility_ended() -> void:
	animation_player_2.stop()

func collect_item(item_name: String) -> void:
	match item_name:
		"gun_item":
			is_gun_unlocked = true
		"double_jump_item":
			is_double_jump_unlocked = true
		"health_pack_item":
			var heal_amount := 10.0
			hit_box.heal(heal_amount)
			hp_changed.emit(hit_box.max_hp, hit_box.hit_points)
	
	item_collected.emit(item_name)
	AudioPlayer.play_sfx("pick")

func immobilize() -> void:
	can_move = false
	hit_box.turn_invincible(99.0)
