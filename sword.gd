extends Area2D

@onready var player = get_parent().get_child(0)
@onready var sprite = $WLongsword
@onready var collision = $CollisionShape2D
var swordUpright = true
@export var damage = 10

func _process(delta):
	position = player.position
	position.y = position.y + 20
	if(sprite.flip_h == false):
		position.x = position.x + 30
		collision.rotation = 44.8
	else:
		position.x = position.x - 80
		
	if(GameState.playerHealth <= 0):
		self.queue_free()
		
	if(Input.is_action_pressed("left")):
		sprite.flip_h = true
		collision.rotation = -44.8
	elif(Input.is_action_pressed("right")):
		sprite.flip_h = false
		collision.rotation = 44.8
	if(Input.is_action_just_pressed("attack") and swordUpright == true):
		rotate(PI / 2)
		$SwordAudio.play() 
		if(sprite.flip_h == false):
			collision.rotate(PI / 2)
		else:
			collision.rotate(-5 * PI / 6)

		swordUpright = false
		
	for each in get_overlapping_bodies():
		_on_body_entered(each)

		
	if(player.invincibilityBuffer == true):
		set_collision_layer_value(4, false)
		set_collision_layer_value(1, false)

	else:
		set_collision_layer_value(4, true)
		set_collision_layer_value(1, true)



func _on_timer_timeout():
	rotate(-PI / 2)
	
	if(sprite.flip_h == false):
		collision.rotate(-PI / 2)
	else:
		collision.rotate(5 * PI / 6)
	
	
	swordUpright = true

func _on_body_entered(body):
	if(body.is_in_group("enemy") and Input.is_action_just_pressed("attack")):
		body.health = body.health - self.damage
