extends Node2D

const RAIO = 40
const VELOCIDADE = 15.0
var angulo_destino = 90.0
@export var spawn : Node2D
@export var flecha :Area2D 
@export var sound : AudioStreamPlayer2D
@export var bow1 :Sprite2D
@export var bow2 :Sprite2D
@export var hand1a : Sprite2D
@export var hand2a : Sprite2D
@export var hand1l : Sprite2D
@export var hand2l : Sprite2D
@export var Player2 : CharacterBody2D
var time = 0
var pode = true
var time2 =0

func shoot():
	flecha.show()
	sound.play()
	flecha.global_rotation = spawn.global_rotation
	flecha.global_position = spawn.global_position
func _process(delta):
	if time >60 && Global.player2 == 8:
		bow2.show()
		bow1.hide()
		hand2a.show()
		hand2l.show()
		hand1l.hide()
		hand1a.hide()
	else:
		hand2a.hide()
		hand2l.hide()
		hand1l.show()
		hand1a.show()
		bow1.show()
		bow2.hide()
	
	
	time+=1
	time2+=1
	if(time >=100000):
		time = 10000
	if(time2 >=100000):
		time2 = 10000
	var direcao = Player2.JOYSTICK2.direcao
	if time > 80 && Global.player2==8:
		Player2.arcoo(direcao)
		shoot()
		time = 0
	if direcao.length() > 0.1:
		angulo_destino = direcao.angle()
		rotation = rotate_toward(rotation, angulo_destino, VELOCIDADE * delta)
		position = Vector2.RIGHT.rotated(rotation) * RAIO
