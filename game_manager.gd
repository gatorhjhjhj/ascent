extends Node

var timer = 1000000

func _process(_delta: float) -> void:
	timer -= 1
	print(timer)
