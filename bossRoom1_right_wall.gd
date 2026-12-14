extends StaticBody2D

func boss_death():
	if(GameState.clearedBoss1 == true):
		$Timer.start()
		get_parent().get_child(-4).stop()
	
func _on_timer_timeout():
	self.queue_free()


func _on_right_wall_tree_exited():
	self.queue_free()
