extends Label


func _ready():
	if(GameState.language == "english"):
		text = "
		Thanks for playing!
		"
	elif(GameState.language == "suomi"):
		text = "
		Kiitos pelata!
		"
