extends loading


func change():
	if(GameState.clearedBoss1 == true):
		get_tree().change_scene_to_file("res://room__1_1.tscn")
		GameState.changeScene()
