extends CanvasLayer

@onready var color_rect: ColorRect = $ColorRect

func fade_in(duration: float = 1.0) -> void:
	color_rect.color.a = 0.0
	var tween: Tween = get_tree().create_tween()
	tween.tween_property(color_rect, "color:a", 1.0, duration)

func fade_out(duration: float = 1.0) -> void:
	color_rect.color.a = 1.0
	var tween: Tween = get_tree().create_tween()
	tween.tween_property(color_rect, "color:a", 0.0, duration)
