extends Node2D

const RAIO = 8
const VELOCIDADE = 5.0
var angulo_destino = 90.0
@export var JOYSTICK1 : Control
func _process(delta):
	var direcao = JOYSTICK1.direcao
	if direcao.length() > 0.1:
		angulo_destino = direcao.angle()
		rotation = rotate_toward(rotation, angulo_destino, VELOCIDADE * delta)
		position = Vector2.RIGHT.rotated(rotation) * RAIO
