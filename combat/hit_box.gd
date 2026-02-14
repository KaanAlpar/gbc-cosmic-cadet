extends Area2D
class_name HitBox

signal died
signal took_damage(amount: float)

@export var max_hp = 100.0
var hit_points = 100.0

func _ready() -> void:
	hit_points = max_hp

func take_damage(amount: float) -> bool:
	var success := false
	
	if amount > 0.0:
		hit_points -= amount
		success = true
		
		if hit_points <= 0.0:
			hit_points = 0.0
			died.emit()
		else:
			took_damage.emit(amount)
	
	return success
