extends loading


func change():
	if(GameState.clearedBoss1 == true):
		get_tree().change_scene_to_file("res://room_1_3.tscn")
		GameState.changeScene()
