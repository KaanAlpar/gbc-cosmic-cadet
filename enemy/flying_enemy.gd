extends CharacterBody2D

@onready var end_position_marker: Marker2D = $EndPosition

@export var speed := 40.0
var direction := Vector2.UP

var start_position := Vector2.ZERO
var end_position := Vector2.ZERO
var destination := Vector2.ZERO

func _ready() -> void:
	start_position = global_position
	end_position = end_position_marker.global_position
	destination = end_position
	direction = (destination - global_position).normalized()

func _physics_process(_delta: float) -> void:
	var dist_to_dest := global_position.distance_to(destination)
	if dist_to_dest < 1.0:
		#print("Arrived at destination!")
		if destination.is_equal_approx(end_position):
			destination = start_position
			#print("Going back to the start!")
		else:
			destination = end_position
			#print("Going to the end position!")
		
		direction = (destination - global_position).normalized()
	
	velocity = direction * speed
	move_and_slide()

func _on_hit_box_died() -> void:
	Instancer.instance_scene_to_level(Instancer.explosion_effect_scene, global_position)
	AudioPlayer.play_sfx("explosion")
	queue_free()

func _on_hit_box_took_damage(_amount: float) -> void:
	AudioPlayer.play_sfx("hurt")
