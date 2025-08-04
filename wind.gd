extends Area2D

@onready var sprite_2d: TextureRect = $Sprite2D

func _ready() -> void:
	sprite_2d.flip_h = true
	await get_tree().create_timer(0.5).timeout
	sprite_2d.flip_h = false
	await get_tree().create_timer(0.5).timeout
