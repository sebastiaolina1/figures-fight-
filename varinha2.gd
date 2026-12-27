extends Node2D

const RAIO = 75
const VELOCIDADE = 8.0
var angulo_destino = 90.0
@export var sound : AudioStreamPlayer2D
@onready var spawn : Node2D = $Spawn
@export var Player2 : CharacterBody2D

var tip = 1
var time = 0
var time2 =0
func especial():
	time2= 0
	pass
func _process(delta):
	if Input.is_action_just_pressed("especial2") && time2 > 1500 && Global.player1==9:
		especial()
	time+=1
	time2+=1
	if(time >=100000):
		time = 10000
	if(time2 >=100000):
		time2 = 10000
	var direcao = Player2.JOYSTICK2.direcao
	if direcao.length() > 0.1:
		angulo_destino = direcao.angle()
		rotation = rotate_toward(rotation, angulo_destino, VELOCIDADE * delta)
		position = Vector2.RIGHT.rotated(rotation) * RAIO
