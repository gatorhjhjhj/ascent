extends Area2D

signal finished

@onready var character_body_2d: CharacterBody2D = $"../CharacterBody2D"

var tracking_time := 200
var speed = 1000

func _ready() -> void:
	visible = false  # start hidden

func start() -> void:
	visible = true  # Show the laser when starting
	add_to_group("LASERS")

	# Track player's Y position for some time
	await _track_player_y()
	
	if name == "laser wall":
		speed = 1250
	else:
		if name == "laser wall2":
			speed = 1500
		else:
			if name == "laser wall3":
				speed = 1750
			else:
				if name == "laser wall4":
					speed = 2000
				else:
					if name == "laser wall5":
						speed = 2100
					else:
						if name == "laser wall6":
							speed = 2200
						else:
							if name == "laser wall7":
								speed = 2300
							else:
								if name == "laser wall8":
									speed = 2400
	
	# Wait before moving
	await get_tree().create_timer(0).timeout

	# Move forward over time (every frame for 1 second)
	var move_time := 3.0  # seconds
	var elapsed := 0.0

	while elapsed < move_time:
		var delta := 0.016
		position.x -= speed * delta
		elapsed += delta
		await get_tree().create_timer(delta).timeout

func _track_player_y() -> void:
	while tracking_time > 0:
		global_position.y = character_body_2d.global_position.y
		tracking_time -= 1
		await get_tree().create_timer(0.01).timeout
		print(tracking_time)

func _on_area_entered(area: Area2D) -> void:
	print("Collided with: ", area.name)
	visible = false
	print("Laser finished moving")
	emit_signal("finished")
	queue_free()
