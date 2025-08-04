extends Label

@onready var letter_sound: AudioStreamPlayer2D = $LetterSound

@export var full_text: String = "You reach the rooftop and spot a sleek private jet, door unlocked and ready. With just enough flight training to try, you climb in and power it up. As the engines roar, you glance down through the glass ceiling of the luxury suite below—and freeze. Inside is the gang that’s been hunting you, casually lounging until one of them looks up and locks eyes with you. It’s their jet. You slam the throttle, launching off the roof just as chaos breaks out below. Moments later, black pursuit planes rise from nearby rooftops, cutting through the sky in hot pursuit. Now you’re flying for your life in a stolen jet, chased by the very people you just escaped, with nothing but your head start—and your desperation—keeping you ahead.\nGO!!"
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
			get_tree().change_scene_to_file("res://plane?.tscn")  # Replace with your actual scene path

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
