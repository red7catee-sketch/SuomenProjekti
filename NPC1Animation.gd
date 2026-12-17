extends AnimatedSprite2D



func _process(delta):
	play("idle")
	await animation_finished
