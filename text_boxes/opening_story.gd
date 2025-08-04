extends Label

@onready var letter_sound: AudioStreamPlayer2D = $LetterSound

@export var full_text: String = "The date is September 27th, 2012. You are in the USA. Your name is Marvin. Your brother is called Birk, and is a die-hard Chargers fan. On the 23rd, they lost 27-3 against the Falcons. Birk had made a $10 000 bet on this game at a pub. On the 24th, he realised that guy he made a bet with, a 40 year old Mexican man, was a leader of a local gang. He spent the 25th and 26th avoiding that gang, and told you what had happened. At 5 am today, he was taken from his apartment, and driven to a warehouse. The gang had then said they would kill him if you didn’t pay back his bet. They then sent the address. You have to get there in 2 hours before they kill him. The gang is swarming the streets, and if they catch you, you will have to pay them 10 grand. So you go on the rooftops.\n\nGO!!"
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
			get_tree().change_scene_to_file("res://main.tscn")  # Replace with your actual scene path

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
