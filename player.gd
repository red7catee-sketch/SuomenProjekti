extends RigidBody2D


var damage = 5
@onready var rays = [$RayCastDown4, $RayCastDown3]
@onready var animation = $AnimatedSprite2D
var invincibilityBuffer = false
var enemyOverlap = false
var whichEnemy: RigidBody2D

var Player_hit_platform = false
var cooldown = false
var touchingLava = false



func _process(delta):
	if(GameState.playerHealth <= 0):
		pass
	else:
		
		#checking rays
		var Player_on_ground = false
		Player_hit_platform = false
		var Player_new_platform = false
		for cast in rays:
			if(cast.on_ground == true):
				Player_on_ground = true
			if(cast.hit_platform == true):
				Player_hit_platform = true
			if(cast.new_platform == true):
				Player_new_platform = true	
			if(cast.hitEnemy == true and is_instance_valid(cast.enemyRef)):
				enemyOverlap = true
				whichEnemy = cast.enemyRef
			
				
				
		
		if($checkEnemyLeft.is_colliding()):
			var left = $checkEnemyLeft.get_collider()
			if(is_instance_valid(left) and left.is_in_group("enemy")):
				enemyOverlap = true
				whichEnemy = left
		elif($checkEnemyRight.is_colliding()):
			var right = $checkEnemyRight.get_collider()
			if(is_instance_valid(right) and right.is_in_group("enemy")):
				enemyOverlap = true
				whichEnemy = right
		else:
			enemyOverlap = false
		
			
		
		if(Input.is_action_pressed("right") and self.linear_velocity.x < 500):
			apply_impulse(Vector2(30, 0), Vector2(0, 0))

			
		if(Input.is_action_pressed("left") and self.linear_velocity.x < 500 and self.linear_velocity.x > -500):
			apply_impulse(Vector2(-30, 0), Vector2(0, 0))

		
		if(Input.is_action_pressed("up") and Player_on_ground == true and self.linear_velocity.y > -800):
			apply_impulse(Vector2(0, -230), Vector2(0, 0))
			$JumpAudio.play()
			
			
		
		if(Input.is_action_just_pressed("Heal") and cooldown == false and GameState.playerHealth < 100):
			GameState.changePlayerHealth("add", 30)
			$HealCooldown.start()
			$HealAudio.play()
			cooldown = true
		
			
		
		#phase through platform
		if(Input.is_action_pressed("down") and Player_hit_platform == true):
			self.set_collision_mask_value(1, false)
			
		#hit new platform
		if(Player_hit_platform == true and Player_new_platform == true):
			set_collision_mask_value(1, true)


	#if you're on the floor
		if(Player_on_ground == true and Player_hit_platform == false):
			set_collision_mask_value(1, true)
			
			
		for collision in get_colliding_bodies():
			if(collision.is_in_group("enemy") and invincibilityBuffer == false):
				GameState.changePlayerHealth("sub", collision.damage)
				$HurtAudio.play()
				set_collision_layer_value(1, false)
				collision.set_collision_layer_value(1, false)
				collision.startLayerTimer = true
				
				invincibilityBuffer = true
				$Buffer.start()
				touchingLava = false
			elif(collision.is_in_group("lava") and invincibilityBuffer == false):
				GameState.changePlayerHealth("sub", 5)
				$HurtAudio.play()
				set_collision_layer_value(1, false)
				invincibilityBuffer = true
				$Buffer.start()
				touchingLava = true
			else: 
				touchingLava = false
				


func _buffer_timeout():
	if(enemyOverlap == true and is_instance_valid(whichEnemy)):
		GameState.changePlayerHealth("sub", whichEnemy.damage)
		$HurtAudio.play()
		
		$Buffer.start()
	else:
		if(is_instance_valid(whichEnemy)):
			whichEnemy.resetLayers = true
		invincibilityBuffer = false
		set_collision_layer_value(1, true)


func _on_heal_cooldown_timeout():
	cooldown = false
