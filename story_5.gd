extends Label


func _ready():
	if(GameState.language == "english"):
		text = "
		But this game isn't really an exploration game because I didn't have time to expand it.
		"
	elif(GameState.language == "suomi"):
		text = "
		Mutta tämä peli ei ole tutkimus peli koska minulla ei ole aika laajentaa.
		"
