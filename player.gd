extends RigidBody2D

var on_ground = false
var hit_platform = false
var count = 0
func _process(delta):
	if(Input.is_action_pressed("right") and self.linear_velocity.x < 500 and hit_platform == false):
		apply_impulse(Vector2(30, 0), Vector2(0, 0))
	#if(Input.is_action_just_released("right")):
	#	apply_impulse(Vector2(-40, 0), Vector2(0, 0))
	if(Input.is_action_pressed("left") and self.linear_velocity.x < 500 and self.linear_velocity.x > -500 and hit_platform == false):
		apply_impulse(Vector2(-30, 0), Vector2(0, 0))
	#if(Input.is_action_just_released("left")):
	#	apply_impulse(Vector2(40, 0), Vector2(0, 0))
	if(Input.is_action_pressed("up") and on_ground == true and self.linear_velocity.y > -800):
		apply_impulse(Vector2(0, -230), Vector2(0, 0))
	if(Input.is_action_pressed("down")):
		pass
