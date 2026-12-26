extends Node2D

const RAIO = 40
const VELOCIDADE = 12.0
var angulo_destino = 90.0
@export var spawn : Node2D
@export var bullet : Node2D
@export var bala :Area2D 
@export var sound : AudioStreamPlayer2D
@export var carregado :Sprite2D
var time = 0
@export var ESPECIAL : Node2D
var pode = true
var time2 =0
func especial2():
	shoot()
	await get_tree().create_timer(0.5).timeout
	shoot()
	await get_tree().create_timer(0.5).timeout
	shoot()
	await get_tree().create_timer(0.5).timeout
	shoot()
	await get_tree().create_timer(0.5).timeout
	shoot()
	await get_tree().create_timer(0.5).timeout
	shoot()
	await get_tree().create_timer(0.5).timeout
	shoot()
	await get_tree().create_timer(0.5).timeout
	shoot()
	await get_tree().create_timer(0.5).timeout
	shoot()
	await get_tree().create_timer(0.5).timeout
func especial():
	print("oioioi")
	pode=false
	especial2()
	await get_tree().create_timer(5).timeout
	ESPECIAL.position.y = -50
	await get_tree().create_timer(2).timeout
	especial2()
	await get_tree().create_timer(5).timeout
	ESPECIAL.position.y = -50
	time2 = 0
	pode = true
func shoot():
	sound.play()
	bala.show()
	bullet.global_rotation = spawn.global_rotation
	bullet.global_position = spawn.global_position
func _process(delta):
	if time2 >1500:
		carregado.show()
	else:
		carregado.hide()
	if Input.is_action_just_pressed("shoot2") && time > 40 && Global.player2==4:
		shoot()
		time = 0
	if Input.is_action_just_pressed("especial2") && time2 > 1500 && Global.player2==4:
		especial()
		time2 = 0
	time+=1
	time2 +=1
	if(time >=100000):
		time = 10000
	if(time2 >=100000):
		time2 = 10000
	var direcao = Input.get_vector("ui_left2", "ui_right2", "ui_up2", "ui_down2")
	if direcao != Vector2.ZERO:
		angulo_destino = direcao.angle()
	if Input.get_vector("ui_left2", "ui_right2", "ui_up2", "ui_down2") && pode:
		rotation = rotate_toward(rotation, angulo_destino, VELOCIDADE * delta)
	if !pode:
		rotation = rotate_toward(rotation, deg_to_rad(-90), VELOCIDADE * delta)
	position = Vector2.RIGHT.rotated(rotation) * RAIO
