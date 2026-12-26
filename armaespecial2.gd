extends Node2D

const SPEED = 1100.0

func _process(delta):
	position += Vector2.DOWN.rotated(rotation) * SPEED * delta
