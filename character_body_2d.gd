extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var jump: AudioStreamPlayer2D = $jump
@onready var death: AudioStreamPlayer2D = $death

const SPEED = 400.0
const JUMP_VELOCITY = -900.0

var in_fan = 0
var going_up = 0
var health = 200

func _physics_process(delta: float) -> void:
	if in_fan == 0:
		if not is_on_floor():
			velocity += get_gravity() * delta
			animated_sprite_2d.play("jump")

func _process(_delta: float) -> void:
	if velocity.y < 0:
		going_up = 1
	else:
		going_up = 0
	if in_fan == 1 and going_up == 1:
		global_position.y -= 7
	

	if is_on_floor():
		if Input.is_action_pressed("left") or Input.is_action_pressed("right"):
			animated_sprite_2d.play("run")
		else:
			animated_sprite_2d.play("idle")
	
	if Input.is_action_just_pressed("up") and is_on_floor():
		jump.play()
		velocity.y = JUMP_VELOCITY
	
	var direction := Input.get_axis("left", "right")
	if direction:
			velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	move_and_slide()
	
	if Input.is_action_just_pressed("restart"):
		get_tree().change_scene_to_file("res://main.tscn")
		
	if global_position.y > 1356:
		death.play()
		await get_tree().create_timer(0.3).timeout
		get_tree().change_scene_to_file("res://main.tscn")


func _on_area_2d_2_body_entered(body: Node2D) -> void:
	if body.name == "CharacterBody2D":
		in_fan = 1


func _on_area_2d_2_body_exited(body: Node2D) -> void:
	if body.name == "CharacterBody2D":
		in_fan = 0


func _on_plane_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
