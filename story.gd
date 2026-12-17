extends Label


func _ready():
	if(GameState.language == "english"):
		text = "
		<-- story
		\ngame -->
		"
	elif(GameState.language == "suomi"):
		text = "
		<-- tarina
		\npeli -->
		"
