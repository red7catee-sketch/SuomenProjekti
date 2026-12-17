extends Label


func _ready():
	if(GameState.language == "english"):
		text = "
		Oh, so you wanted a story? Well, I don't have one. I tried to think of one, 
		\nbut I don't have any ideas. You can keep going left if you'd like.
		"
	elif(GameState.language == "suomi"):
		text = "
		Ah, niin haluat tarina? No, minulla ei ole. Yritin luulla tarina, mutta minulla ei ole ideaa. 
		Voit jatkaa mennä vasempaan jos haluat.
		"
