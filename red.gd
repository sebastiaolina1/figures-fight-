extends Node2D
@export var SPEED : int = 500
func _process(delta):
	var direcao = Vector2.RIGHT.rotated(rotation)
	position += direcao * SPEED * delta
