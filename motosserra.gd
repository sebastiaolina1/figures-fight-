extends Node2D

const RAIO = 100
const VELOCIDADE = 5.0
var angulo_destino = 90.0
func _process(delta):
	var direcao = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if direcao != Vector2.ZERO:
		angulo_destino = direcao.angle()
	if Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down"):
		rotation = rotate_toward(rotation, angulo_destino, VELOCIDADE * delta)
	position = Vector2.RIGHT.rotated(rotation) * RAIO
