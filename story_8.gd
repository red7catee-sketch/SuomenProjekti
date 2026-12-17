extends Label


func _ready():
	if(GameState.language == "english"):
		text = "
		You made it this far? Thanks! Now go back the other way and play the game.
		"
	elif(GameState.language == "suomi"):
		text = "
		Kulhet niin kaukana tänne? Kiitos! Menne muuta suuntaa nyt ja pelata peli.
		"
