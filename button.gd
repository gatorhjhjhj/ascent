extends Button

func _on_pressed() -> void:
	get_tree().change_scene_to_file("res://text_boxes/opening_text.tscn")
