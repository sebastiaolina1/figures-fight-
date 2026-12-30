extends Node2D

const RAIO = 100
const VELOCIDADE = 12.0
var angulo_destino = 90.0
var time = 0
@export var especiall : Area2D
@export var foice_especial : AnimatedSprite2D
@export var carregado : Sprite2D
@export var player1 : CharacterBody2D
func _ready():
	foice_especial.hide()
func especial():
	especiall.ativar()
	foice_especial.show()
	$Area2D.dan = 3
	$Area2D.cura = 10
	await get_tree().create_timer(10).timeout
	$Area2D.dan = 7
	$Area2D.cura = 5
	foice_especial.hide()
	time = 0
func _process(delta):
	if time >2000:
		carregado.show()
	else:
		carregado.hide()
	if Input.is_action_just_pressed("especial") && Global.player1 == 5 && time>2000:
		especial()
		time = 0
	time+=1
	if time>10000:
		time = 10000
	var direcao = player1.JOYSTICK1.direcao
	if direcao.length() >0.1:
		angulo_destino = direcao.angle()
		rotation = rotate_toward(rotation, angulo_destino, VELOCIDADE * delta)
		position = Vector2.RIGHT.rotated(rotation) * RAIO
	
