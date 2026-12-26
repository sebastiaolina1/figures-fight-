extends Control

@onready var centro = $Centro

const RAIO = 80.0

var direcao = Vector2.ZERO
var puxando = false
var toque_id = -1
var posicao_inicial: Vector2
func _ready():
	posicao_inicial = centro.position
func _gui_input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			puxando = event.pressed
			if not puxando:
				direcao = Vector2.ZERO
				centro.position = posicao_inicial
	if event is InputEventMouseMotion and puxando:
		var diferenca = event.position - posicao_inicial
		diferenca = diferenca.limit_length(RAIO)
		centro.position = posicao_inicial + diferenca
		direcao = diferenca / RAIO
	if event is InputEventScreenTouch:
		puxando = event.pressed
		if not puxando:
			direcao = Vector2.ZERO
			centro.position = posicao_inicial
	if event is InputEventScreenDrag and puxando:
		var diferenca = event.position - posicao_inicial
		diferenca = diferenca.limit_length(RAIO)
		centro.position = posicao_inicial + diferenca
		direcao = diferenca / RAIO
