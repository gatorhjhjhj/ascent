extends TileMap

@onready var tile_map_dodge: TileMap = self  # Reference to itself after ready

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("debug"):  # Use `is_action_just_pressed` for toggle behavior
		pass

# var enabled_0 = tile_map_dodge.is_layer_enabled(0)  # Get current state inside function
# tile_map_dodge.set_layer_enabled(0, not enabled_0)  # Toggle the layer
