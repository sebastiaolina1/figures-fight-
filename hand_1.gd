extends Node2D

const RAIO = 100
const VELOCIDADE = 8.0
var angulo_destino = 0.0
func _process(delta):
	var direcao = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if direcao != Vector2.ZERO:
		angulo_destino = direcao.angle()
	rotation = lerp_angle(rotation, angulo_destino, VELOCIDADE * delta)
	position = Vector2.RIGHT.rotated(rotation) * RAIO
