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
	sound.play()
	bala.show()
	bullet.global_rotation = spawn.global_rotation
	bullet.global_position = spawn.global_position
func _process(delta):
	
	if Input.is_action_just_pressed("shoot2") && time > 40 && Global.player2==4:
		shoot()
		time = 0
	time+=1
	if(time >=100000):
		time = 10000
	var direcao = Input.get_vector("ui_left2", "ui_right2", "ui_up2", "ui_down2")
	if direcao != Vector2.ZERO:
		angulo_destino = direcao.angle()
	if Input.get_vector("ui_left2", "ui_right2", "ui_up2", "ui_down2"):
		rotation = rotate_toward(rotation, angulo_destino, VELOCIDADE * delta)
	position = Vector2.RIGHT.rotated(rotation) * RAIO
