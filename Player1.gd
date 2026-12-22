extends CharacterBody2D

const SPEED = 200.0
const JUMP_VELOCITY = -600.0

var vida = 100

@export var Barra : ProgressBar
@export var HIT : AudioStreamPlayer2D
@export var SPRITE : Sprite2D
@export var SPRITE2 : Sprite2D
@export var SPRITE3 : Sprite2D
@export var SPRITE3hand : Sprite2D
@export var SPRITE3handm : Sprite2D
@export var SPRITE3hands : Sprite2D
@export var ENEMY : CharacterBody2D
@export var CLOUDS : Node2D
@export var PLACAR : Label
@export var motosserra : Node2D
@export var arma: Node2D
@export var espada : Node2D
@export var motosserra_Area: Area2D
@export var arma_Area : Area2D
@export var espada_Area: Area2D
@export var chef : Node2D

var one = 0
var two = 0
var X
var Y

var tempo_pulo = 0.0
var pulou = false
var tempo_movimento = 0.0
var ultima_direcao = 0


func _ready():
	if Global.color1 == 2:
		SPRITE.hide()
		SPRITE2.hide()
		SPRITE3.show()
	else:
		SPRITE.show()
		SPRITE2.hide()
		SPRITE3.hide()

	tool(Global.player1)
	X = position.x
	Y = position.y


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if velocity.y > 230:
		velocity.y = 230

	# PULO: segurar ui_accept por 1 segundo
	if Input.is_action_pressed("ui_accept"):
		tempo_pulo += delta

		if tempo_pulo >= 0.3 and not pulou and is_on_floor():
			velocity.y = JUMP_VELOCITY
			pulou = true
	else:
		tempo_pulo = 0.0
		pulou = false

	# MOVIMENTAÇÃO: atraso de 0,2 segundo
	var direction := Input.get_axis("ui_left", "ui_right")

	if direction != 0:
		if direction != ultima_direcao:
			tempo_movimento = 0.0

		tempo_movimento += delta

		if tempo_movimento >= 0.2:
			velocity.x = direction * SPEED
		else:
			velocity.x = 0

		ultima_direcao = direction
	else:
		tempo_movimento = 0.0
		ultima_direcao = 0
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()


func reset():
	position = Vector2(position.x, -700)
	velocity = Vector2(0, velocity.y)


func efeito_dano():
	SPRITE.hide()
	SPRITE2.show()
	SPRITE3.hide()

	await get_tree().create_timer(0.2).timeout

	if Global.color1 == 2:
		SPRITE.hide()
		SPRITE3.show()
		SPRITE2.hide()
	else:
		SPRITE.show()
		SPRITE3.hide()
		SPRITE2.hide()


func dano(x):
	HIT.play()
	vida -= x

	if vida <= 0:
		chef.retry()
		vida = 100
		print("morreu 1")
		reset()
		restart()
		ENEMY.restart()
		two += 1
		PLACAR.text = str(one) + " - " + str(two)
		apagar()

	Barra.value = vida
	efeito_dano()


func restart():
	position = Vector2(X, Y)
	vida = 100
	Barra.value = vida
	velocity = Vector2(0, 0)
	_ready()


func win():
	chef.retry()
	one += 1
	reset()
	restart()
	ENEMY.restart()
	PLACAR.text = str(one) + " - " + str(two)
	apagar()


func apagar():
	await get_tree().create_timer(1.5).timeout
	PLACAR.text = ""


func tool(t):
	if t == 1:
		t = randi_range(2, 4)
		Global.player1 = t
	if t == 3:
		if Global.color1 == 2:
			SPRITE3hands.show()
		arma.hide()
		arma_Area.monitoring = false
		motosserra.hide()
		espada.show()
		motosserra_Area.monitoring = false
		espada_Area.monitoring = true

	if t == 2:
		if Global.color1 == 2:
			SPRITE3handm.show()
		arma.hide()
		arma_Area.monitoring = false
		motosserra.show()
		espada.hide()
		motosserra_Area.monitoring = true
		espada_Area.monitoring = false

	if t == 4:
		if Global.color1 == 2:
			SPRITE3hand.show()
		arma.show()
		arma_Area.monitoring = true
		motosserra.hide()
		espada.hide()
		motosserra_Area.monitoring = false
		espada_Area.monitoring = false


func new():
	one = 0
	two = 0
	PLACAR.text = ""
	vida = 100
	position = Vector2(X, Y)
	velocity = Vector2.ZERO
	Barra.value = vida
	ENEMY.restart()
	CLOUDS.restart()
	_ready()
