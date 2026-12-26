extends Node2D

var tempo = 0.0
func _process(delta):
	tempo += delta
	position.x = 45 + sin(tempo/1.5) * 5
