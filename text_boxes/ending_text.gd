extends Label

@onready var letter_sound: AudioStreamPlayer2D = $LetterSound

@export var full_text: String = "You crouch behind a crate, lasers still humming around you. The gang leader paces just beyond a low wall, smug and unbothered. Your heart pounds, but you grit your teeth and leap over the barrier. He barely turns before your fist slams into his face, sending him stumbling back. Seizing the moment, you rip the cane from his grip and swing it with everything you’ve got. The crack echoes through the warehouse as it connects with his skull—he drops, unconscious or worse. Breathing hard, you search the warehouse, pushing through crates and dim corridors until you find Birk—tied up, bruised, thinner than you remember, but alive. He looks up weakly and gives the faintest nod. You cut him loose and carry him out, past the fallen boss, through the still-locked gate you force open. You lay him gently in the passenger seat of the car and drive home, the night finally still."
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
			get_tree().change_scene_to_file("res://end_screen.tscn")  # Replace with your actual scene path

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
