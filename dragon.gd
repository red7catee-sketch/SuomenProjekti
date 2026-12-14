extends enemyBase

func _process(delta):
	death()
	for each in get_colliding_bodies():
		if(each.is_in_group("lava")):
			self.queue_free()
	apply_impulse(Vector2(-15.0, 0.0), Vector2(0.0, 0.0))
	
func _reset_layer_timeout():
	_reset_layer_timeout()


func _on_avoid_lock_timeout():
	self.queue_free()
