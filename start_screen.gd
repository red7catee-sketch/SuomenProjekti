extends Control


func _ready():
	if(GameState.GameStart == false):
		show()
	else:
		hide()
