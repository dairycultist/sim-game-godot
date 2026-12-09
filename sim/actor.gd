extends Sprite2D

# actors have children that represent their characteristics
# characters entirely determine actor behaviour, both passive (occuring at all
# times, e.g. losing HP from bleeding out) and active (trying to find a healing
# item to address said bleeding out)
# which characteristic's active behaviour is chosen to be used is determined by
# a priority system, where characteristics can return an int saying how important
# acting on their active behaviour is. the highest is chosen by the actor

var tiles: TileMapLayer
var dest: Vector2

func _ready() -> void:
	tiles = get_parent()
	dest = global_position

func _process(delta: float) -> void:
	
	var path: PackedVector2Array = tiles.get_pos_path(global_position, get_global_mouse_position())
	
	if path.size() > 1:
		dest = path[1] * 64.0 + Vector2(32.0, 32.0)
	
	global_position.x = move_toward(global_position.x, dest.x, delta * 100.0)
	global_position.y = move_toward(global_position.y, dest.y, delta * 100.0)
