extends RayCast2D


func _process(delta):
	force_raycast_update() # Recalculates immediately
	if(is_colliding()):
		var collision = get_collider()
		if(is_instance_valid(collision) and collision.has_method("hello")):
			collision.hello()
		if(collision.is_class("StaticBody2D")):
			Player.hit_platform = true
			Player.physics_material_override.friction = 0.4
	else:
		Player.hit_platform = false

	
