extends AnimatedSprite2D

func _process(_delta: float) -> void:
	var parent = get_parent().get_parent()
	if "health" in parent:
		var health = str(parent.health)
		play(health)
