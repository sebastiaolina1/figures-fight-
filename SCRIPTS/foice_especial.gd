extends Area2D

@export var seguir : Node2D
@export var destino : Node2D
@export var velocidade = 135.0
var ativa = false

func _physics_process(delta):
	if ativa and seguir:
		var direcao = (seguir.global_position - global_position).normalized()
		global_position += direcao * velocidade * delta
func ativar():
	global_position = destino.global_position
	show()
	set_deferred("monitoring", true)
	ativa = true
	await get_tree().create_timer(10).timeout
	desativar()

func desativar():
	ativa = false
	hide()
	set_deferred("monitoring", false)

func _on_body_entered(body):
	if body.name == "PLAYER 2":
		body.lentidao(10,0.5)
		body.dano(30)
		desativar()
