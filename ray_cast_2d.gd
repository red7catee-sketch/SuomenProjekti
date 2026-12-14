extends RayCast2D

var platform1
var on_ground = false
var new_platform = false
var hit_platform = false
var hitEnemy = false
var enemyRef: RigidBody2D
var onIce = false

func _physics_process(delta):
	if is_colliding():
		var collision = get_collider()
		if(collision.is_class("StaticBody2D")):
			#if on ice
			if(collision.is_in_group("ice")):
				get_parent().physics_material_override.friction = 0.2
			else:
				get_parent().physics_material_override.friction = 0.8
			on_ground = true
			
			#on platforms
			if(collision.is_in_group("platform")):
				hit_platform = true
				if(collision != platform1 and platform1 != null):
					new_platform = true
				else:
					new_platform = false
				platform1 = collision
			#on floor
			else:
				hit_platform = false
		#if on enemy
		elif(collision.is_in_group("enemy")):
			hitEnemy = true
			enemyRef = collision
			if(collision.is_in_group("dragon")):
				on_ground = true
				get_parent().physics_material_override.friction = 0.4
#in air
	else:
		on_ground = false
		get_parent().physics_material_override.friction = 0.4
		
