extends Node2D

@export var playerCharacter: PackedScene

func _ready():
	var spawn = playerCharacter.instantiate()
	add_child(spawn)
	spawn.global_position = self.global_position
	#spawn.show()
	
