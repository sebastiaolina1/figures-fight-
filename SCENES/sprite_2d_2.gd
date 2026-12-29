extends Sprite2D

@export var VELOCIDADE = 600.0

func _process(delta: float) -> void:
	rotation_degrees += VELOCIDADE * delta
