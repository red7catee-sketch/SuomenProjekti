extends Control


func _process(delta):
	if(GameState.dead == true):
		show()
	else:
		hide()
