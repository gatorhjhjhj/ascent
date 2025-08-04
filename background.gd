extends AudioStreamPlayer2D

@onready var music: AudioStreamPlayer2D = $"."

func _ready() -> void:
	music.stream.loop = true  # Enable looping
	music.play()              # Start playing the music
