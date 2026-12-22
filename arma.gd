extends Node2D

const RAIO = 40
const VELOCIDADE = 12.0
var angulo_destino = 90.0
@export var spawn : Node2D
@export var bullet : Node2D
@export var bala :Area2D 
@export var sound : AudioStreamPlayer2D
var time = 0
func shoot():
	bala.show()
	sound.play()
	bullet.global_rotation = spawn.global_rotation
	bullet.global_position = spawn.global_position
func _process(delta):
	if Input.is_action_just_pressed("shoot") && time > 40 && Global.player1==4:
		shoot()
		time = 0
	time+=1
	if(time >=100000):
		time = 10000
	var direcao = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if direcao != Vector2.ZERO:
		angulo_destino = direcao.angle()
	if Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down"):
		rotation = rotate_toward(rotation, angulo_destino, VELOCIDADE * delta)
	position = Vector2.RIGHT.rotated(rotation) * RAIO
