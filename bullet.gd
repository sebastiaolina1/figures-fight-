extends Node2D

const SPEED = 1500.0

func _process(delta):
	position += Vector2.RIGHT.rotated(rotation) * SPEED * delta
