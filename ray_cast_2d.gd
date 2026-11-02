extends RayCast2D


func _process(delta):
	if is_colliding():
		Player.on_ground = true
		Player.physics_material_override.friction = 0.8
	else:
		Player.on_ground = false
