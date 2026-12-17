extends Label


func _ready():
	if(GameState.language == "english"):
		text = "
		For example, what are you? I wanted you to be a monster escaping a dungeon, but it'd become 
		\nmore obious to the player as they progress.
		"
	elif(GameState.language == "suomi"):
		text = "
		Esimerkiksi, mitä olet? Halusasin sinä olla hirviö pakenee tyrmästä, mutta olisi selvämpi 
		\npelajaalle kun hän edistyy. 
		"
