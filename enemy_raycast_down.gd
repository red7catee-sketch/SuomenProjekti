extends RayCast2D


func _physics_process(delta):
	if(is_colliding() == true):
		get_parent().enemy_on_ground = true
	else:
		get_parent().enemy_on_ground = false
