extends Label


func _ready():
	if(GameState.language == "english"):
		text = "
		We're the wall of dragons!
		"
	elif(GameState.language == "suomi"):
		text = "
		Olemme muurin lohikäärme!
		"
