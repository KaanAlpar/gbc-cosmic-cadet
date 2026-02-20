extends Area2D
class_name HitBox

signal died
signal took_damage(amount: float)

signal invincibility_ended

@onready var invincibility_timer: Timer = $InvincibilityTimer

@export var max_hp = 100.0
var hit_points = 100.0

var is_invincible := false

func _ready() -> void:
	hit_points = max_hp

func take_damage(amount: float) -> bool:
	var success := false
	
	if amount > 0.0 && !is_invincible:
		hit_points -= amount
		success = true
		
		if hit_points <= 0.0:
			hit_points = 0.0
			died.emit()
		else:
			took_damage.emit(amount)
	
	return success

func turn_invincible(seconds: float) -> void:
	if !is_invincible:
		is_invincible = true
		invincibility_timer.wait_time = seconds
		invincibility_timer.start()

func _on_invincibility_timer_timeout() -> void:
	is_invincible = false
	invincibility_ended.emit()

func heal(amount: float) -> void:
	if amount > 0.0:
		hit_points += amount
		if hit_points > max_hp:
			hit_points = max_hp

func die() -> void:
	take_damage(hit_points)
