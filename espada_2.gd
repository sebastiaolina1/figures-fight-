extends Node2D

const RAIO = 100
const VELOCIDADE = 12.0
var angulo_destino = 90.0
var time = 0
@export var player2 : CharacterBody2D
@export var carregado :Sprite2D
func _process(delta):
	if time >250:
		carregado.show()
	else:
		carregado.hide()
	time+=1
	if time > 10000:
		time = 0
	var direcao = Input.get_vector("ui_left2", "ui_right2", "ui_up2", "ui_down2")
	if direcao != Vector2.ZERO:
		angulo_destino = direcao.angle()
	rotation = rotate_toward(rotation, angulo_destino, VELOCIDADE * delta)
	position = Vector2.RIGHT.rotated(rotation) * RAIO
	if Input.is_action_just_pressed("especial2") && time >250 && Global.player2==3:
		time = 0
		player2.impulso(Vector2.RIGHT.rotated(rotation))
