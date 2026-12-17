extends Label

func _ready():
	if(GameState.language == "english"):
		text = "
		I needed to think of two different games to propose.
		"
	elif(GameState.language == "suomi"):
		text = "
		Tarvitsin luulla kaksia erilainen pelia ehdottaa.
		"
