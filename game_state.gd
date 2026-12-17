extends Node

var language: String
var GameStart = true
var dead = false
var onDeathScreen = false
var playerHealth = 100
var clearedBoss1 = false
var checkpoint: String

signal editPlayerHealth



func _ready():
	GameStart = false
	GameState.editPlayerHealth.connect(HUD.get_child(-2).update)
	get_parent().get_child(-2).hide()
	#.get_child(-1)
	
func changeScene():
	if(language == ""):
		language = "english"
	changePlayerHealth("", 0)

func _process(delta):
	if(dead == true and onDeathScreen == false):
		get_parent().get_child(-2).hide()
		get_tree().change_scene_to_file("res://death_screen.tscn")
		onDeathScreen = true
		

func restart(complete: bool):
	if(complete == false):
		dead = false
		onDeathScreen = false
		changePlayerHealth("add", 100)
	else:
		dead = false
		onDeathScreen = false
		changePlayerHealth("add", 100)
		clearedBoss1 = false
	get_parent().get_child(-1).show()


func changePlayerHealth(operation: String, num: int):
	if(operation == "add"):
		if((playerHealth + num) > 100):
			playerHealth = 100
		else:
			playerHealth = playerHealth + num
	elif(operation == "sub"):
		playerHealth = playerHealth - num
	if(playerHealth < 0):
		playerHealth = 0
	emit_signal("editPlayerHealth", playerHealth)
