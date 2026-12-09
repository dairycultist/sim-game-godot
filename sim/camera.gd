extends Camera2D

func _process(delta: float) -> void:
	
	var mouse_uv := get_viewport().get_mouse_position() / get_viewport_rect().size * 2.0 - Vector2.ONE
	
	if max(abs(mouse_uv.x), abs(mouse_uv.y)) > 0.7:
		global_position += mouse_uv * 500.0 * delta
