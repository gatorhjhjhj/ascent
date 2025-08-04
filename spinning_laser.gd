extends Area2D

@export var rotation_speed: float = 0.01
@export var switch_time: float = 2.0  # seconds to spin in one direction

var direction: int = 1
var time_elapsed: float = 0.0

func _ready() -> void:
	add_to_group("LASERS")

func _process(delta: float) -> void:
	time_elapsed += delta
	if time_elapsed >= switch_time:
		direction *= -1  # Flip direction
		time_elapsed = 0.0
	
	global_rotation += rotation_speed * direction
