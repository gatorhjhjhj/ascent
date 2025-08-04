extends Label

@onready var letter_sound: AudioStreamPlayer2D = $LetterSound

@export var full_text: String = "A towering building fills the windshield—there’s no room to turn, no way out. You brace for impact. The crash rips through steel and glass, and you’re thrown forward—then down. Suddenly, you slam into a luxury car through its open sunroof, dazed but alive. Gasping, you spot a lockbox on the dash. Inside: spare keys. Without thinking, you start the engine. Tires screech. You’re driving—escaping—again.\n\n\n\n\n\n\nGO!!"
@export var typing_speed := 0.07

var is_skipping := false
var typing_done := false
var ready_to_continue := false

func _ready() -> void:
	text = ""
	type_text()

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("up"):
		if not typing_done:
			is_skipping = true
			letter_sound.pitch_scale = randf_range(0.6, 1.0)
			letter_sound.volume_db += 10
			letter_sound.play()
		elif ready_to_continue:
			get_tree().change_scene_to_file("res://car?.tscn")  # Replace with your actual scene path

func type_text() -> void:
	typing_done = false
	is_skipping = false
	text = ""

	for i in full_text.length():
		if is_skipping:
			break
		text += full_text[i]

		var c := full_text[i]
		if c != " " and c != "\n" and c != "\t":
			letter_sound.pitch_scale = randf_range(0.6, 1.0)
			letter_sound.play()

		await get_tree().create_timer(typing_speed).timeout

	text = full_text
	typing_done = true
	ready_to_continue = true
