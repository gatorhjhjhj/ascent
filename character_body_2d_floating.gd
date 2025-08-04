extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var area_2d: Area2D = $Area2D
@export var speed: float = 200.0
var health = 10
var already_collided_areas := {}
var invincible = false

func _ready():
	var timer = Timer.new()
	timer.one_shot = true
	timer.wait_time = 2.0
	timer.name = "InvincibilityTimer"
	add_child(timer)
	timer.connect("timeout", Callable(self, "_on_invincibility_timeout"))

func _process(_delta: float):
	var input_vector = Vector2.ZERO

	if Input.is_action_pressed("down") or Input.is_action_pressed("up") or Input.is_action_pressed("left") or Input.is_action_pressed("right"):
		animated_sprite_2d.play("idle")
		if Input.is_action_pressed("left"):
			input_vector.x -= 1
		if Input.is_action_pressed("right"):
			input_vector.x += 1
		if Input.is_action_pressed("up"):
			input_vector.y -= 1
		if Input.is_action_pressed("down"):
			input_vector.y += 1
	else:
		animated_sprite_2d.play("run")

	input_vector = input_vector.normalized()
	velocity = input_vector * speed
	move_and_slide()
	
	if health == 0:
		get_tree().change_scene_to_file("res://boss_phases/boss manager.tscn")

func _on_area_2d_area_entered(area: Area2D) -> void:
	if invincible:
		return
	
	if area.is_in_group("LASERS") and not already_collided_areas.has(area.get_instance_id()):
		health -= 1
		already_collided_areas[area.get_instance_id()] = true
		invincible = true
		$InvincibilityTimer.start()

func _on_area_2d_area_exited(area: Area2D) -> void:
	var id = area.get_instance_id()
	if already_collided_areas.has(id):
		already_collided_areas.erase(id)

func _on_invincibility_timeout():
	invincible = false
