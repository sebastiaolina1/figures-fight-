extends Sprite2D

@export var VELOCIDADE = 10000.0

func _process(delta: float) -> void:
	rotation_degrees += VELOCIDADE * delta
