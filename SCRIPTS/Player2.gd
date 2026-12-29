extends CharacterBody2D

var SPEED = 175.0
var vida = 100
const JUMP_VELOCITY = -275.0
var jumps = 0
var afogado = false
var impulsionado = false
var dan = 5
@export var marreta : Node2D
@export var marreta_Area : Area2D
@export var SPRITE3handma : Sprite2D
@export var arco : Node2D
@export var JOYSTICK2 : Control
@export var PALHAÇO : Sprite2D
@export var CABELUDO : Node2D
@export var SMILE : Sprite2D
@export var SUPERMAN : Sprite2D
@export var PIRATA : Sprite2D
@export var GEOMETRY : Sprite2D
@export var Barra : TextureProgressBar
@export var HIT : AudioStreamPlayer2D
@export var SPRITE : Sprite2D
@export var CHAPEU : Sprite2D
@export var NERD : Sprite2D
@export var SPRITE2 : Sprite2D
@export var SPRITE3 : Sprite2D
@export var SPRITE3hand : Sprite2D
@export var SPRITE3handm : Sprite2D
@export var SPRITE3hands : Sprite2D
@export var SPRITE3handf : Sprite2D
@export var SPRITE3handk : Sprite2D
@export var SPRITE3handa : Sprite2D
@export var SPRITE3handv : Sprite2D
@export var varinha : Node2D
@export var varinha_Area : Area2D
@export var katana : Node2D
@export var katana_Area : Area2D
@export var ENEMY : CharacterBody2D
@export var motosserra : Node2D
@export var espada : Node2D
@export var teclado : Node2D
@export var motosserra_Area: Area2D
@export var arma : Node2D
@export var arma_Area: Area2D
@export var espada_Area: Area2D
@export var foice : Node2D
@export var foice_Area : Area2D
@export var teclado_Area : Area2D
@export var SPRITE3handt : Sprite2D
var X
var Y
var tempo_pulo = 0.0
var pulou = false
var tempo_movimento = 0.0
var ultima_direcao = 0
var ivulneravel = false

func _ready():
	tool(Global.player2)

	if Global.color2 == 2:
		SPRITE.hide()
		SPRITE2.hide()
		SPRITE3.show()
	else:
		SPRITE.show()
		SPRITE2.hide()
		SPRITE3.hide()

	X = position.x
	Y = position.y


func _physics_process(delta: float) -> void:
	if afogado:
		dano(dan)
	if not is_on_floor():
		velocity += get_gravity() * delta*0.2

	if velocity.y > 230:
		velocity.y = 230

	# PULO: segurar ui_accept2 por 1 segundo
	if Input.is_action_pressed("ui_accept2"):
		tempo_pulo += delta

		if tempo_pulo >= 0.3 and not pulou and jumps >0:
			velocity.y = JUMP_VELOCITY
			pulou = true
			jumps = 0
	else:
		tempo_pulo = 0.0
		pulou = false
	if is_on_floor():
		jumps = 1
	elif not is_on_floor() and jumps == 1:
		jumps = 0
	if not impulsionado:
		var direcao = JOYSTICK2.direcao
		velocity.x = direcao.x * SPEED
	move_and_slide()

func reset():
	position = Vector2(position.x, -700)
	velocity = Vector2(0, velocity.y)


func efeito_dano():
	SPRITE.hide()
	SPRITE2.show()
	SPRITE3.hide()

	await get_tree().create_timer(0.2).timeout

	if Global.color2 == 2:
		SPRITE.hide()
		SPRITE3.show()
		SPRITE2.hide()
	else:
		SPRITE.show()
		SPRITE3.hide()
		SPRITE2.hide()

func dano(x):
	if ivulneravel == true:
		return
	HIT.play()
	vida -= x
	if vida <= 0:
		vida = 100
		print("morreu 2")
		ENEMY.win()

	Barra.value = vida
	efeito_dano()


func restart():
	position = Vector2(X, Y)
	vida = 100
	Barra.value = vida
	velocity = Vector2(0, 0)
	_ready()


func tool(t):
	if Global.skin2 == 2:
		CHAPEU.show()
	else:
		CHAPEU.hide()
	if Global.skin2 == 3:
		NERD.show()
	else:
		NERD.hide()
	if Global.skin2 == 4:
		CABELUDO.show()
	else:
		CABELUDO.hide()
	if Global.skin2 == 5:
		PALHAÇO.show()
	else:
		PALHAÇO.hide()
	if Global.skin2 == 6:
		SMILE.show()
	else:
		SMILE.hide()
	if Global.skin2 == 7:
		SUPERMAN.show()
	else:
		SUPERMAN.hide()
	if Global.skin2 == 8:
		PIRATA.show()
	else:
		PIRATA.hide()
	if Global.skin2 == 9:
		GEOMETRY.show()
	else:
		GEOMETRY.hide()
	if t == 1:
		t = randi_range(2, 10)
		Global.player2 = t
	if t == 3:
		if Global.color2 == 2:
			SPRITE3hands.show()
		else:
			SPRITE3hands.hide()
		foice.hide()
		foice_Area.monitoring = false
		arma.hide()
		arma_Area.monitoring = false
		motosserra.hide()
		espada.show()
		motosserra_Area.monitoring = false
		espada_Area.monitoring = true
		teclado_Area.monitoring = false
		marreta.hide()
		marreta_Area.monitoring = false
		teclado.hide()
		katana.hide()
		katana_Area.monitoring = false
		arco.hide()
		varinha.hide()
		varinha_Area.monitoring = false
	if t == 2:
		if Global.color2 == 2:
			SPRITE3handm.show()
		else:
			SPRITE3handm.hide()
		foice.hide()
		foice_Area.monitoring = false
		arma.hide()
		arma_Area.monitoring = false
		motosserra.show()
		espada.hide()
		motosserra_Area.monitoring = true
		espada_Area.monitoring = false
		teclado_Area.monitoring = false
		teclado.hide()
		katana.hide()
		katana_Area.monitoring = false
		arco.hide()
		varinha.hide()
		marreta.hide()
		marreta_Area.monitoring = false
		varinha_Area.monitoring = false
	if t == 4:
		if Global.color2 == 2:
			SPRITE3hand.show()
		else:
			SPRITE3hand.hide()
		foice.hide()
		foice_Area.monitoring = false
		arma.show()
		arma_Area.monitoring = true
		motosserra.hide()
		espada.hide()
		motosserra_Area.monitoring = false
		espada_Area.monitoring = false
		teclado_Area.monitoring = false
		teclado.hide()
		katana.hide()
		katana_Area.monitoring = false
		marreta.hide()
		marreta_Area.monitoring = false
		arco.hide()
		varinha.hide()
		varinha_Area.monitoring = false
	if t == 5:
		if Global.color2 == 2:
			SPRITE3handf.show()
		else:
			SPRITE3handf.hide()
		foice.show()
		foice_Area.monitoring = true
		arma.hide()
		arma_Area.monitoring = false
		motosserra.hide()
		espada.hide()
		motosserra_Area.monitoring = false
		espada_Area.monitoring = false
		teclado_Area.monitoring = false
		teclado.hide()
		marreta.hide()
		marreta_Area.monitoring = false
		katana.hide()
		katana_Area.monitoring = false
		arco.hide()
		varinha.hide()
		varinha_Area.monitoring = false
	if t == 6:
		if Global.color2 == 2:
			SPRITE3handt.show()
		else:
			SPRITE3handt.hide()
		teclado.show()
		teclado_Area.monitoring = true
		foice.hide()
		foice_Area.monitoring = false
		arma.hide()
		arma_Area.monitoring = false
		motosserra.hide()
		espada.hide()
		motosserra_Area.monitoring = false
		espada_Area.monitoring = false
		katana.hide()
		marreta.hide()
		marreta_Area.monitoring = false
		katana_Area.monitoring = false
		arco.hide()
		varinha.hide()
		varinha_Area.monitoring = false
	if t == 7:
		if Global.color2 == 2:
			SPRITE3handk.show()
		else:
			SPRITE3handk.hide()
		katana.show()
		katana_Area.monitoring = true
		teclado.hide()
		teclado_Area.monitoring = false
		foice.hide()
		marreta.hide()
		marreta_Area.monitoring = false
		foice_Area.monitoring = false
		arma.hide()
		arma_Area.monitoring = false
		motosserra.hide()
		espada.hide()
		motosserra_Area.monitoring = false
		espada_Area.monitoring = false
		arco.hide()
		varinha.hide()
		marreta.hide()
		marreta_Area.monitoring = false
		varinha_Area.monitoring = false
	if t == 8:
		if Global.color2 == 2:
			SPRITE3handa.show()
		else:
			SPRITE3handa.hide()
		arco.show()
		katana.hide()
		katana_Area.monitoring = false
		teclado.hide()
		teclado_Area.monitoring = false
		foice.hide()
		foice_Area.monitoring = false
		arma.hide()
		arma_Area.monitoring = false
		motosserra.hide()
		espada.hide()
		motosserra_Area.monitoring = false
		espada_Area.monitoring = false
		varinha.hide()
		marreta.hide()
		marreta_Area.monitoring = false
		varinha_Area.monitoring = false
	if t == 9:
		if Global.color2 == 2:
			SPRITE3handv.show()
		else:
			SPRITE3handv.hide()
		varinha.show()
		varinha_Area.monitoring = true
		arco.hide()
		katana.hide()
		katana_Area.monitoring = false
		teclado.hide()
		teclado_Area.monitoring = false
		foice.hide()
		foice_Area.monitoring = false
		arma.hide()
		arma_Area.monitoring = false
		motosserra.hide()
		espada.hide()
		motosserra_Area.monitoring = false
		marreta.hide()
		marreta_Area.monitoring = false
		espada_Area.monitoring = false
	if t == 10:
		if Global.color2 == 2:
			SPRITE3handma.show()
		else:
			SPRITE3handma.hide()
		marreta.show()
		marreta_Area.monitoring = true
		varinha.hide()
		varinha_Area.monitoring = false
		arco.hide()
		katana.hide()
		katana_Area.monitoring = false
		teclado.hide()
		teclado_Area.monitoring = false
		foice.hide()
		foice_Area.monitoring = false
		arma.hide()
		arma_Area.monitoring = false
		motosserra.hide()
		espada.hide()
		motosserra_Area.monitoring = false
		espada_Area.monitoring = false
func cura(c):
	if(vida>100):
		vida = 100
	vida+= c
	Barra.value = vida
func especial_motosserra():
	SPEED = 225
	await get_tree().create_timer(15).timeout
	SPEED = 175
func afogou(damage):
	dan = damage
	velocity.y = JUMP_VELOCITY+200
	jumps=1
	afogado = true
func fora():
	afogado = false
func impulso(direcao: Vector2):
	impulsionado = true
	velocity = direcao.normalized() * 600
	await get_tree().create_timer(0.4).timeout
	impulsionado = false
func ivulnerabilidade(h):
	ivulneravel = true
	await get_tree().create_timer(h).timeout
	ivulneravel = false
func arcoo(direcao):
	velocity = direcao.normalized() * -125
func lentidao(tempo, potencia):
	SPEED *= potencia
	await get_tree().create_timer(tempo).timeout
	SPEED /= potencia
