extends Label



func _ready():
	if(GameState.language == "english"):
		text = "
		You died
		"
	elif(GameState.language == "suomi"):
		text = "
		Kuolit
		"
