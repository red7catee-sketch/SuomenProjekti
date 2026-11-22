extends Node

var language: String
var GameStart = true
var dead = false

func _ready():
	GameStart = false


func _process(delta):
	if(dead == true):
		get_tree().change_scene_to_file("res://death_screen.tscn")
	#if(GameStart == true):
		#StartScreen.hide()
		#Player.show()
	#else:
		#Player.hide()
