extends TileMap

var speed_y = 1
@onready var tile_map_2: TileMap = $"."

func _process(delta: float) -> void:
	global_position.y += 1
