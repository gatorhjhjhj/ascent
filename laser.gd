extends Area2D

@onready var area_2d: Area2D = $".."
@onready var laser: Area2D = $"."

func _ready() -> void:
	add_to_group("LASERS")

func _process(delta: float) -> void:
	global_position.x = area_2d.global_position.x
