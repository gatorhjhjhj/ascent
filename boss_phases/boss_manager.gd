extends Node

const PHASES := {
	"phase_1": { "scene": "res://boss_phases/phase_1.tscn", "duration": 15.0 },
	"phase_2": { "scene": "res://boss_phases/phase_2.tscn", "duration": 34.0 },
	"phase_4": { "scene": "res://boss_phases/phase_4.tscn", "duration": 25.0 }
}

var phase_order := ["phase_1", "phase_2", "phase_4"]
var current_index := 0
var first_round_complete := false
var random_phase_start_time := -1.0
var random_phase_time_limit := 120.0  # Set to 30 seconds for testing
var exit_after_current_phase := false

#Volume control (in decibels). 0.0 is default volume, -10 is quieter, +3 is louder.
var music_volume := +10

func _ready() -> void:
	var music_player = $AudioStreamPlayer2D
	music_player.stream = load("res://bg music (1).mp3")
	music_player.volume_db = music_volume
	music_player.play()

	play_next_phase()

func play_next_phase() -> void:
	if first_round_complete and not exit_after_current_phase:
		var elapsed = (Time.get_ticks_msec() / 1000.0) - random_phase_start_time
		if elapsed >= random_phase_time_limit:
			exit_after_current_phase = true

	var phase_key = phase_order[current_index]
	var phase_data = PHASES[phase_key]

	for child in get_children():
		if child != $AudioStreamPlayer2D:
			child.queue_free()

	await get_tree().process_frame

	print("Playing:", phase_key)

	var scene = load(phase_data["scene"]) as PackedScene
	var instance = scene.instantiate()
	add_child(instance)

	await get_tree().create_timer(phase_data["duration"]).timeout

	if exit_after_current_phase:
		$AudioStreamPlayer2D.stop()
		get_tree().change_scene_to_file("res://text_boxes/ending_text.tscn")
		return

	current_index += 1
	if current_index >= phase_order.size():
		current_index = 0
		if not first_round_complete:
			first_round_complete = true
			random_phase_start_time = Time.get_ticks_msec() / 1000.0
		else:
			phase_order.shuffle()

	play_next_phase()
