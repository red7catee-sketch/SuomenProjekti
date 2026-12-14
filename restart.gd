extends Button

func _ready():
	HUD.hide()

func _on_pressed():
	get_tree().change_scene_to_file("res://starting_room.tscn")
	GameState.restart(true)
	HUD.show()
