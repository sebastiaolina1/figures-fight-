extends Node2D

const RAIO = 70
const VELOCIDADE = 8.0
var angulo_destino = 90.0
@export var sound : AudioStreamPlayer2D
@onready var spawn : Node2D = $SPAWN
@export var Player2 : CharacterBody2D
@export var domo : Sprite2D
@export var domo_Area : Area2D
@export var sprite : Sprite2D
@export var sprite_teleport : Sprite2D
@export var sprite_escudo : Sprite2D
@export var sprite_tiro : Sprite2D
@export var especial_teleport : Node2D
var tip = 1
var time = 0
var H =1
var time2 =0
func _ready():
	domo.hide()
func especial():
	if H==1:
		time2= 0
		domo_Area.monitoring = true
		Player2.ivulnerabilidade(8)
		domo_Area.Show()
		await  get_tree().create_timer(6).timeout
		domo.hide()
		await  get_tree().create_timer(0.3).timeout
		domo.show()
		await  get_tree().create_timer(0.3).timeout
		domo.hide()
		await  get_tree().create_timer(0.3).timeout
		domo.show()
		await  get_tree().create_timer(0.3).timeout
		domo.hide()
		await  get_tree().create_timer(0.3).timeout
		domo.show()
		await  get_tree().create_timer(0.3).timeout
		domo.hide()
		domo_Area.monitoring = false
		H = randi_range(1,1)
func _process(delta):
	if Input.is_action_just_pressed("especial2") && time2 > 350 && Global.player2==9:
		especial()
	time+=1
	time2+=1
	if time2>350:
		if H==1:
			sprite.hide()
			sprite_teleport.hide()
			sprite_escudo.show()
	else:
		sprite.show()
		sprite_escudo.hide()
		sprite_teleport.hide()
		sprite_tiro.hide()
	if(time >=100000):
		time = 10000
	if(time2 >=100000):
		time2 = 10000
	var direcao = Player2.JOYSTICK2.direcao
	if direcao.length() > 0.1:
		angulo_destino = direcao.angle()
		rotation = rotate_toward(rotation, angulo_destino, VELOCIDADE * delta)
		position = Vector2.RIGHT.rotated(rotation) * RAIO
