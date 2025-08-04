extends Label

@onready var letter_sound: AudioStreamPlayer2D = $LetterSound

@export var full_text: String = "You screech the stolen car to a halt in front of a rundown warehouse—the gang’s hideout. They’ve got your brother inside. You step out, heart pounding, and push open the rusted gate. It slams shut behind you and locks with a loud clang. Ahead, in the shadows, stands the gang leader: bald, suited, gripping a black cane.
“You had better be here to pay the 10 grand,” he growls.
“No. Never,” you snap.
He smirks. “Then die.”
With a flick of his cane, glowing blue lasers erupt from the walls. You dive, just missing a blast as it scorches the ground behind you.


GO!!"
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
			get_tree().change_scene_to_file("res://boss_phases/boss manager.tscn")  # Replace with your actual scene path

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
