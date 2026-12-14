extends enemyBase

var enemy_on_ground = false

func _physics_process(delta):
	death()
	if(enemy_on_ground == true):
		apply_impulse(Vector2(0.0, -30.0), Vector2(0.0, 0.0))
		$AnimatedSprite2D.play("Jump")

func _reset_layer_timeout():
	_reset_layer_timeout()
