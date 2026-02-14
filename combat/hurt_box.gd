extends Area2D

signal damage_applied

@export var damage := 10.0

func apply_damage(hitbox: HitBox) -> bool:
	var success := hitbox.take_damage(damage)
	if success:
		damage_applied.emit()
	return success

func _on_area_entered(area: Area2D) -> void:
	if area is HitBox:
		apply_damage(area)
