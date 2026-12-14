extends RayCast2D


func _process(delta):
	if(is_colliding()):
		if(get_collider().is_in_group("player")):
			get_parent().moveLeft = false
			get_parent().moveRight = true
