extends TileMapLayer

@export var noise: NoiseTexture2D

func _ready() -> void:
	
	await noise.changed
	var img := noise.get_image()
	
	var cells: Array[Vector2i]
	
	for x in range(-32, 32):
		for y in range(-32, 32):
			if img.get_pixel(x + 32, y + 32).r > 0.5:
				cells.push_back(Vector2i(x, y))
	
	set_cells_terrain_connect(cells, 0, 0)
