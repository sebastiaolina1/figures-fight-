
extends Node2D

@onready var centro = $TouchScreenButton

const RAIO = 50.0

var direcao = Vector2.ZERO
var puxando = false

func _process(_delta):
	if puxando:
		var dedo = get_global_mouse_position()
		var diferenca = dedo - global_position
		diferenca = diferenca.limit_length(RAIO)
		centro.position = diferenca
		direcao = diferenca.normalized()
	else:
		centro.position = Vector2.ZERO
		direcao = Vector2.ZERO

func _input(event):
	if event is InputEventScreenTouch:
		if event.pressed:
			if centro.get_global_rect().has_point(event.position):
				puxando = true
		else:
			puxando = false
