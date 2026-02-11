extends CharacterBody2D

@onready var sprite_2d: Sprite2D = $Sprite2D

var speed := 100.0
var direction := Vector2.ZERO
var delete_time := 3.0

func _ready() -> void:
	launch(Vector2(-1.0, 0.0), 50.0)

func _physics_process(_delta: float) -> void:
	velocity = direction * speed
	move_and_slide()

func launch(dir: Vector2, move_speed: float) -> void:
	direction = dir
	speed = move_speed
	
	if direction.x < 0.0:
		sprite_2d.flip_h = true
	
	get_tree().create_timer(delete_time).timeout.connect(queue_free)
