extends loading


func change():
	get_tree().change_scene_to_file("res://boss_room_1.tscn")
	GameState.changeScene()
