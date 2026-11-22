extends enemyBase

var enemy_on_ground = false

func _physics_process(delta):
	if(enemy_on_ground == true):
		apply_impulse(Vector2(0.0, -30.0), Vector2(0.0, 0.0))
