extends RigidBody2D


var health = 100
var damage = 5
#@onready var rays = [$RayCastDown, $RayCastDown2, $RayCastDown3]
@onready var rays = [$RayCastDown4, $RayCastDown3]

func _process(delta):
	#checking rays
	var Player_on_ground = false
	var Player_hit_platform = false
	var Player_new_platform = false
	for cast in rays:
		if(cast.on_ground == true):
			Player_on_ground = true
		if(cast.hit_platform == true):
			Player_hit_platform = true
		if(cast.new_platform == true):
			Player_new_platform = true	
	
	if(Input.is_action_pressed("right") and self.linear_velocity.x < 500):
		apply_impulse(Vector2(30, 0), Vector2(0, 0))
	if(Input.is_action_pressed("left") and self.linear_velocity.x < 500 and self.linear_velocity.x > -500):
		apply_impulse(Vector2(-30, 0), Vector2(0, 0))
	
	if(Input.is_action_pressed("up") and Player_on_ground == true and self.linear_velocity.y > -800):
		apply_impulse(Vector2(0, -230), Vector2(0, 0))
		
		
	
		
	
	#phase through platform
	if(Input.is_action_pressed("down") and Player_hit_platform == true):
		self.set_collision_mask_value(1, false)
		
	#hit new platform
	if(Player_hit_platform == true and Player_new_platform == true):
		#Player.
		set_collision_mask_value(1, true)


#if you're on the floor
	if(Player_on_ground == true and Player_hit_platform == false):
		#Player.
		set_collision_mask_value(1, true)
	for collision in get_colliding_bodies():
		_on_body_entered(collision)


func _on_body_entered(body):
	if(body.is_in_group("enemy")):
		health = health - body.damage
	if(health <= 0):
		GameState.dead = true


#add invincibility buffer
