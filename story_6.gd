extends Label

func _ready():
	if(GameState.language == "english"):
		text = "
		I also didn't know what to call this game. It's always the names. Fun fact: 
			\nMistä was a placeholder name that I didn't find a replacement for.
		"
	elif(GameState.language == "suomi"):
		text = "
		En tiedä mitä nimetä tämä peli myös. Se aina nimit. Hauska fakta: 
			\nMistä oli paikkamerkki, jolle en löytää korvike.
		"
