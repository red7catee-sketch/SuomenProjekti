extends Label


func update(int):
	text = "Health: " + str(int)
	add_theme_font_size_override("font_size", 42)
	self.position.x = 220
	self.position.y = 40
	get_parent().get_child(-1).show()
