extends Label


func _ready():
	if(GameState.language == "english"):
		text = "
		The other game was also going to be an exploration game, but there'd be no combat. It was 
		\ngoing to be about a girl finding her sister and what happened to her. I might still make that.
		"
	elif(GameState.language == "suomi"):
		text = "
		Muuta pelia olisi tutkimus peli myös, mutta se ei olisi taistelua. Tarina olisi tyttö etsii siskolle ja 
		\nmitä tapatui hänelle. Ehkä luon.
		"
