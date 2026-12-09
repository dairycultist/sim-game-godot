extends Sprite2D

# actors have children that represent their characteristics
# characters entirely determine actor behaviour, both passive (occuring at all
# times, e.g. losing HP from bleeding out) and active (trying to find a healing
# item to address said bleeding out)
# which characteristic's active behaviour is chosen to be used is determined by
# a priority system, where characteristics can return an int saying how important
# acting on their active behaviour is. the highest is chosen by the actor

func _process(delta: float) -> void:
	print(get_local_mouse_position())
