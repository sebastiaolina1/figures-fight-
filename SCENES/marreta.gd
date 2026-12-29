extends Node2D

const RAIO = 80
const VELOCIDADE = 4.0
var angulo_destino = 90.0
var time = 0
@export var player1 : CharacterBody2D
var Player1 : CharacterBody2D = player1
@export var JOYSTICK1 : Control
func _process(delta):
	time+=1
	if time > 10000:
		time = 0
	var direcao = JOYSTICK1.direcao
	if direcao.length() > 0.1:
		angulo_destino = direcao.angle()
		rotation = rotate_toward(rotation, angulo_destino, VELOCIDADE * delta)
		position = Vector2.RIGHT.rotated(rotation) * RAIO
	if Input.is_action_just_pressed("especial") && time >1200 && Global.player1==10 :
		time = 0
