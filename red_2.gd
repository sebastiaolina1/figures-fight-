extends Node2D
@export var SPEED : int = 500
var on = false
func _process(delta):
	if on:
		var direcao = Vector2.RIGHT.rotated(rotation)
		position += direcao * SPEED * delta
