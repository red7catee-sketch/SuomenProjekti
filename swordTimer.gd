extends Timer



func _process(delta):
	if(Input.is_action_just_pressed("attack") and get_parent().swordUpright == false):
		self.start()
