extends AnimatedSprite2D

@onready var rays = [get_parent().get_child(4), get_parent().get_child(5)]


func _process(delta):
	if(GameState.playerHealth <= 0):
		play("Death")
		await animation_finished
		GameState.dead = true
	
	##checking rays
	var Player_on_ground = false
	for cast in rays:
		if(cast.on_ground == true):
			Player_on_ground = true
			
	if(get_parent().invincibilityBuffer == true):
		play("Hit")
		var once = false
		if(once == false):
			await animation_finished
			once = true
		once = false
		
	#if(Input.is_action_pressed("Heal") and get_parent().cooldown == false and GameState.playerHealth < 100):
		#play("Heal")
		#var once2 = false
		#if(once2 == false):
			#await animation_finished
			#once2 = true
		#once2 = false
		
		
	if((Input.is_action_pressed("down") and get_parent().Player_hit_platform == true) or Player_on_ground == false):
		play("Fall")
		if(Input.is_action_pressed("left")):
			flip_h = true
		elif(Input.is_action_pressed("right")):
			flip_h = false
	elif(Input.is_action_pressed("right")):
		play("Run right")
		flip_h = false
	elif(Input.is_action_pressed("left")):
		play("Run right")
		flip_h = true
	elif(Input.is_action_pressed("up")):
		play("Fall")
	else:
		play("Idle")
