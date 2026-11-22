extends RayCast2D


func _process(delta):
	force_raycast_update() # Recalculates immediately
	if(is_colliding()):
		var collision = get_collider()
		if(is_instance_valid(collision) and collision.has_method("change")):
			collision.change()
		
