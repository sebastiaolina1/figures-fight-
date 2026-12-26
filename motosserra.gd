extends Node2D

const RAIO = 100
const VELOCIDADE = 5.0
var angulo_destino = 90.0
var time = 0
@export var player1 : CharacterBody2D
@export var area : Area2D
@export var sprite : Sprite2D
@onready var area_col : CollisionShape2D = $"Area2D/SERRA COL"
@export var musica : AudioStreamPlayer2D
@export var carregado :Sprite2D

func especial():
	player1.especial_motosserra()
	area.x = 10
	area_col.scale *= 2
	sprite.scale *=2
	musica.play()
	await get_tree().create_timer(15).timeout
	musica.stop()
	sprite.scale /=2
	area_col.scale /= 2
	area.x=3
	time = 0
func _process(delta):
	if time >1500:
		carregado.show()
	else:
		carregado.hide()
	if Input.is_action_just_pressed("especial") && Global.player1 == 2 && time>=1500:
		especial()
		time = 0
	time+=1
	if(time >= 11000):
		time = 10000
	var direcao = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if direcao != Vector2.ZERO:
		angulo_destino = direcao.angle()
	if Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down"):
		rotation = rotate_toward(rotation, angulo_destino, VELOCIDADE * delta)
	position = Vector2.RIGHT.rotated(rotation) * RAIO
