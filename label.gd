extends Label

@onready var label_2: Label = $"."

var timer = 100

func _ready():
	while timer > 0:
		print(timer)
		timer -= 1
		await get_tree().create_timer(1.0).timeout  # Wait 1 second

func _process(_delta: float) -> void:
	label_2.text = "Time: %d" % [timer]
	if timer == 0:
		get_tree().change_scene_to_file("res://title_screen.tscn")
