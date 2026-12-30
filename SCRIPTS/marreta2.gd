extends Node2D

const RAIO = 80
var VELOCIDADE = 4.0
var angulo_destino = 90.0
var time = 0
@export var player2 : CharacterBody2D
@export var JOYSTICK2 : Control
@export var sprite : Sprite2D
@export var charged : Sprite2D
@export var special_sprite : AnimatedSprite2D
@export var thunder : AudioStreamPlayer2D
@export var spawn : Node2D
@export var rain : Node2D
@export var rain_Area : Area2D
@export var rainanime : AnimatedSprite2D
@export var area_marreta : Area2D
var pode = true
func _ready():
	rain_Area.monitoring = false
	special_sprite.hide()
func special():
	time = 0
	pode = false
	
	await get_tree().create_timer(1.5).timeout
	rainanime.play()
	rain.show()
	thunder.play()
	rain_Area.monitoring = true
	area_marreta.dano = 25
	rain.global_position = spawn.global_position
	await get_tree().create_timer(0.5).timeout
	rain_Area.monitoring = false
	pode = true
	rain.hide()
	sprite.hide()
	special_sprite.show()
	special_sprite.play()
	VELOCIDADE = 10
	scale *= 1.5
	await get_tree().create_timer(10).timeout
	scale /= 1.5
	area_marreta.dano = 20
	sprite.show()
	VELOCIDADE = 4
	special_sprite.hide()
	time = 0
func _process(delta):
	time+=1
	if time > 10000:
		time = 0
	var direcao = JOYSTICK2.direcao
	if direcao.length() > 0.1 && pode:
		angulo_destino = direcao.angle()
		rotation = rotate_toward(rotation, angulo_destino, VELOCIDADE * delta)
		position = Vector2.RIGHT.rotated(rotation) * RAIO
	if !pode:
		rotation =rotate_toward(rotation, deg_to_rad(-90), VELOCIDADE * delta*5)
	if time > 1500:
		sprite.hide()
		charged.show()
	else:
		sprite.show()
		charged.hide()
	if Input.is_action_just_pressed("especial2") && time >1500 && Global.player2==10 :
		special()
