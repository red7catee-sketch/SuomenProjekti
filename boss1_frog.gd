extends enemyBase

var moveLeft = false
var moveRight = false


func _physics_process(delta):
	if(health <= 0):
		GameState.clearedBoss1 = true
		death()
	elif(GameState.clearedBoss1 == true):
		self.queue_free()
		get_parent().get_child(-4).stop()
	if(startLayerTimer == true):
		$LayerTimer.start()
		startLayerTimer = false
	

	


func _on_timer_timeout():
	if(moveLeft == true):
		apply_impulse(Vector2(-600.0, -200.0), Vector2(0.0, 0.0))
	elif(moveRight == true):
		apply_impulse(Vector2(600.0, -200.0), Vector2(0.0, 0.0))


func _reset_layer_timeout():
	if(resetLayers == true):
		resetLayers = false
			
		set_collision_mask_value(1, true)
		set_collision_layer_value(1, true)
