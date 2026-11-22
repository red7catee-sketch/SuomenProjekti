extends AnimatedSprite2D

@onready var rays = [get_parent().get_child(-1), get_parent().get_child(-2)]

func _process(delta):
	#checking rays
	var Player_on_ground = false
	for cast in rays:
		if(cast.on_ground == true):
			Player_on_ground = true
	if(Input.is_action_pressed("down") or Player_on_ground == false):
		play("Fall")
		if(Input.is_action_pressed("left")):
			flip_h = true
		else:
			flip_h = false
	elif(Input.is_action_pressed("right")):
		play("Run right")
		flip_h = false
	elif(Input.is_action_pressed("left")):
		play("Run right")
		flip_h = true
	elif(Input.is_action_pressed("up")):
		play("Jump")
	else:
		play("Idle")
