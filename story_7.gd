extends Label

func _ready():
	if(GameState.language == "english"):
		text = "
		But hey, now that there's no more pressure, I can always come back to this...or just drop it...one 
		\nor the other.
		"
	elif(GameState.language == "suomi"):
		text = "
		Muttta, koska se ei ole stressi nyt, voin aina palata tässä...tai luopua...jompikumpi
		"
