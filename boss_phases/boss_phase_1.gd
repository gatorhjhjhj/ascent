extends Area2D

@onready var area_2d: Area2D = $"."
@onready var laser: Area2D = $laser

var random
var loop = 1

func _ready() -> void:
	while loop > 0:
		random = randi_range(424, 727)
		area_2d.global_position.x = random
		await get_tree().create_timer(1).timeout
		laser.visible = true
		await get_tree().create_timer(1).timeout
		laser.visible = false
		await get_tree().create_timer(1).timeout
