extends TileMapLayer

@export var noise: NoiseTexture2D

var navgrid = AStarGrid2D.new()

func _ready() -> void:
	
	# init pathfinding
	navgrid.region = Rect2i(-32, -32, 64, 64)
	navgrid.cell_size = Vector2(64, 64)
	navgrid.update()
	#print(navgrid.get_id_path(Vector2i(0, 0), Vector2i(3, 4))) # Prints [(0, 0), (1, 1), (2, 2), (3, 3), (3, 4)]
	#print(navgrid.get_point_path(Vector2i(0, 0), Vector2i(3, 4))) # Prints [(0, 0), (16, 16), (32, 32), (48, 48), (48, 64)]
	
	# create walls
	await noise.changed
	var img := noise.get_image()
	
	var cells: Array[Vector2i]
	
	for x in range(-32, 32):
		for y in range(-32, 32):
			if img.get_pixel(x + 32, y + 32).r > 0.5:
				cells.push_back(Vector2i(x, y))
				navgrid.set_point_solid(Vector2i(x, y), true)
	
	set_cells_terrain_connect(cells, 0, 0)
