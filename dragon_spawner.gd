extends Node2D

@export var dragon: PackedScene

func _on_timer_timeout():
	var babyDragon = dragon.instantiate()
	add_child(babyDragon)
	babyDragon.global_position = self.global_position
