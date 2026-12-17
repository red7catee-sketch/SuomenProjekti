extends Button


func _ready():
	if(GameState.language == "english"):
		text = "
		Try again from checkpoint
		"
	elif(GameState.language == "suomi"):
		text = "
		Yrritää taas tarkastuspisteesta
		"


func _on_pressed():
	get_tree().change_scene_to_file(GameState.checkpoint)
	GameState.restart(false)
