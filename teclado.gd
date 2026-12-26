extends Node2D

const RAIO = 90
const VELOCIDADE = 8.0
var angulo_destino = 90.0
@export var sound : AudioStreamPlayer2D
@export var carregado :Sprite2D
@export var nota : Area2D
@export var nota2 : Area2D
@onready var spawn : Node2D = $Spawn
@export var Player1 : CharacterBody2D
@export var especialNode : Node2D
@export var sound1 : AudioStreamPlayer2D
@export var sound2: AudioStreamPlayer2D
@export var sound3 : AudioStreamPlayer2D
@export var sound4: AudioStreamPlayer2D
@export var sound5 : AudioStreamPlayer2D
@export var sound6: AudioStreamPlayer2D
@export var sound7 : AudioStreamPlayer2D

var tip = 1
var time = 0
var time2 =0
func especial():
	time2= 0
	
	especialNode.now()
	print("working20")
	especialNode.global_position = Player1.global_position
func shoot(h):
	if h == 1:
		sound1.play()
	if h == 2:
		sound2.play()
	if h == 3:
		sound3.play()
	if h == 4:
		sound4.play()
	if h == 5:
		sound5.play()
	if h == 6:
		sound6.play()
	if h == 7:
		sound7.play()
	if(tip >2):
		tip=1
	if tip==1:
		nota.on = true
		nota.global_rotation = spawn.global_rotation
		nota.global_position = spawn.global_position
	if tip == 2:
		nota2.on = true
		nota2.global_rotation = spawn.global_rotation
		nota2.global_position = spawn.global_position
func _process(delta):
	if time2 > 1500:
		carregado.show()
	else:
		carregado.hide()
	if Input.is_action_just_pressed("especial") && time2 > 1500 && Global.player1==6:
		especial()
	if time >80:
		tip +=1
		time = 0
		if(Global.player1 == 6):
			shoot(randi_range(1, 7))
	time+=1
	time2+=1
	if(time >=100000):
		time = 10000
	if(time2 >=100000):
		time2 = 10000
	var direcao = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if direcao != Vector2.ZERO:
		angulo_destino = direcao.angle()
	if Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down"):
		rotation = rotate_toward(rotation, angulo_destino, VELOCIDADE * delta)
	position = Vector2.RIGHT.rotated(rotation) * RAIO
