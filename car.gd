extends CharacterBody2D

@onready var character_body_2d: CharacterBody2D = $"."
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var speed_y = -300
var speed_x = 300
var rotate = 0.5
var end = 0
var allow_move = 1

func _process(delta: float) -> void:
	velocity.y = speed_y
	if end == 0 and allow_move == 1:
		var direction := Input.get_axis("left", "right")
		
		if direction == 1:
			character_body_2d.rotation = rotate
		else:
			if direction == -1:
				character_body_2d.rotation = 0 - rotate
			else:
				character_body_2d.rotation = 0
		
		if direction:
				velocity.x = direction * speed_x
		else:
			velocity.x = move_toward(velocity.x, 0, speed_x)
		move_and_slide()
	
	if global_position.y <= -5100:
		end = 1
		get_tree().change_scene_to_file("res://text_boxes/warehouse_text.tscn")
	else:
		end = 0
		
	if velocity.y == 0:
		if end == 0:
			allow_move = 0
			animated_sprite_2d.play("explosion")
			await get_tree().create_timer(0.3).timeout
			get_tree().change_scene_to_file("res://car?.tscn")
			print(global_position.y)
