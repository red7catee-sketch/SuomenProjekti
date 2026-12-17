extends Button


func _ready():
	if(GameState.language == "english"):
		text = "
		Start Over
		"
	elif(GameState.language == "suomi"):
		text = "
		Aloittaa Alusta
		"

func _on_pressed():
	get_tree().change_scene_to_file("res://starting_room.tscn")
	GameState.restart(true)
