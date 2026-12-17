extends Label


func _ready():
	if(GameState.language == "english"):
		text = "
		W - jump
		\nA - left
		\nD - right
		\n'\' - heal
		\nreturn/enter - attack
		"
	elif(GameState.language == "suomi"):
		text = "
		W - hyppiä
		\nA - vasen
		\nD - oikea
		\n'\' - paratua
		\nreturn/enter - hyökätä
		"
