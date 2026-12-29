extends Node2D

var RAIO = 150
var VELOCIDADE = 20.0
var angulo_destino = 90.0
var time = 0
@export var player1 : CharacterBody2D
@export var player2 : CharacterBody2D
@export var charged : Sprite2D
func especial():
	time = 0
	VELOCIDADE = 50
	scale = scale*2
	RAIO = 325
	await get_tree().create_timer(15).timeout
	RAIO = 150
	scale /= 2
	time = 0
	VELOCIDADE = 20
func _process(delta):
	time+=1
	if time > 10000:
		time = 0
	if time > 1500:
		charged.show()
	else:
		charged.hide()
	var direcao = player2.JOYSTICK2.direcao
	if direcao.length() > 0.1:
		angulo_destino = direcao.angle()
		rotation = rotate_toward(rotation, angulo_destino, VELOCIDADE * delta)
		position = Vector2.RIGHT.rotated(rotation) * RAIO
	if Input.is_action_just_pressed("especial2") && time >1500 && Global.player2==7 :
		especial()
