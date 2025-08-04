extends CharacterBody2D

@onready var character_body_2d: CharacterBody2D = $"."
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var speed_y = 200
var speed_x = 400
var rotate = 0.5
var end = 0

func _process(delta: float) -> void:
	if end == 0:
		velocity.x = speed_x
		var direction := Input.get_axis("up", "down")
		
		if direction == 1:
			character_body_2d.rotation = rotate
		else:
			if direction == -1:
				character_body_2d.rotation = 0 - rotate
			else:
				character_body_2d.rotation = 0
		
		if direction:
				velocity.y = direction * speed_y
		else:
			velocity.y = move_toward(velocity.y, 0, speed_y)
		move_and_slide()
	else:
		rotation = 90
	
	if velocity.x == 0:
		if global_position.x >= 7000:
			end == 1
			get_tree().change_scene_to_file("res://text_boxes/explosion_text.tscn")
		else:
			animated_sprite_2d.play("explosion")
			await get_tree().create_timer(1).timeout
			get_tree().change_scene_to_file("res://plane?.tscn")
