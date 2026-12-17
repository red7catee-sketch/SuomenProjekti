extends Label



func _ready():
	if(GameState.language == "english"):
		text = "
		S - go through platforms
		"
	elif(GameState.language == "suomi"):
		text = "
		S - mennä läpi asemalaiturit
		"
