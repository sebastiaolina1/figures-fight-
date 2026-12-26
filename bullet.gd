extends Node2D

const SPEED = 1300.0

func _process(delta):
	position += Vector2.RIGHT.rotated(rotation) * SPEED * delta
