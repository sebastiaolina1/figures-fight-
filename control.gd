
extends Control

@onready var bola = $JoyStick1/TouchScreenButton

var puxando = false
var direcao = Vector2.ZERO

const RAIO = 60

func _input(event):
	if event is InputEventScreenTouch:
		if event.pressed:
			if get_global_rect().has_point(event.position):
				puxando = true
		else:
			puxando = false
			direcao = Vector2.ZERO
			bola.position = Vector2(60, 60)

	if event is InputEventScreenDrag and puxando:
		var centro = Vector2(60, 60)
		var posicao = event.position - global_position
		var diferenca = posicao - centro

		diferenca = diferenca.limit_length(RAIO)

		bola.position = centro + diferenca
		direcao = diferenca / RAIO
