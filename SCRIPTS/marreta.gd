extends Node2D

const RAIO = 80
var VELOCIDADE = 4.0
var angulo_destino = 90.0
var time = 0
@export var player1 : CharacterBody2D
var Player1 : CharacterBody2D = player1
@export var JOYSTICK1 : Control
@export var charged : Sprite2D
@export var sprite : Sprite2D
@export var spawn : Node2D
@export var rain : Node2D
@export var sprite_special : AnimatedSprite2D
@export var rain_Area : Area2D
@export var thunder : AudioStreamPlayer2D
@export var rainanime : AnimatedSprite2D
@export var area_marreta : Area2D
var pode = true
func _ready():
	rain_Area.monitoring = false
	sprite_special.hide()
func special():
	pode = false
	await get_tree().create_timer(1.5).timeout
	rainanime.play()
	rain.show()
	thunder.play()
	rain_Area.monitoring = true
	rain.global_position = spawn.global_position
	area_marreta.dano = 25
	await get_tree().create_timer(0.5).timeout
	rain_Area.monitoring = false
	rain.hide()
	pode = true
	time = 0
	VELOCIDADE = 10
	sprite_special.play()
	sprite_special.show()
	sprite.hide()
	scale *= 1.5
	await get_tree().create_timer(10).timeout
	area_marreta.dano = 20
	scale /= 1.5
	sprite.show()
	sprite_special.hide()
	VELOCIDADE = 4
func _process(delta):
	time+=1
	if time > 10000:
		time = 0
	var direcao = JOYSTICK1.direcao
	if time > 1500:
		charged.show()
		sprite.hide()
	else:
		charged.hide()
		sprite.show()
	if direcao.length() > 0.1 and pode:
		angulo_destino = direcao.angle()
		rotation = rotate_toward(rotation, angulo_destino, VELOCIDADE * delta)
		position = Vector2.RIGHT.rotated(rotation) * RAIO
	if !pode:
		rotation =rotate_toward(rotation, deg_to_rad(-90), VELOCIDADE * delta*5)
	if Input.is_action_just_pressed("especial") && time >1500 && Global.player1==10:
		special()
