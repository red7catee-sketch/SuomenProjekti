extends Node2D

@export var playerCharacter: PackedScene
@export var playerSword: PackedScene

func _ready():
	GameState.checkpoint = get_parent().scene_file_path
	var spawn = playerCharacter.instantiate()
	var sword = playerSword.instantiate()
	add_child(spawn)
	spawn.global_position = self.global_position
	add_child(sword)
	sword.global_position.x = self.global_position.x + 10
	sword.global_position.y = self.global_position.y
	
