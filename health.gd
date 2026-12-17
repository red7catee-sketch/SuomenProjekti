extends Label


func update(int):
	if(GameState.language == "english"):
		text = "Health: " + str(int)
	elif(GameState.language == "suomi"):
		text = "Terveys: " + str(int)
	add_theme_font_size_override("font_size", 42)
	self.position.x = 220
	self.position.y = 40
	get_parent().show()
	#get_child(-1).
