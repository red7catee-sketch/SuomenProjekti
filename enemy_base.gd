extends RigidBody2D

class_name enemyBase

@export var health: int
@export var damage: int
var startLayerTimer = false
var resetLayers = false

func _physics_process(delta):
	pass
	#

func death():
	if(health <= 0):
		self.queue_free()
		

func _reset_layer_timeout():
	if(resetLayers == true):
		resetLayers = false
		set_collision_mask_value(1, true)
		set_collision_layer_value(1, true)
