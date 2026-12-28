extends Area2D

const SPEED = 500.0
func _process(delta):
	position += Vector2.RIGHT.rotated(rotation) * SPEED * delta
var on = false

func _on_body_entered(body):
	if body.name == "PLAYER 2":
		body.dano(5)
		on = false

@export var seguir : Node2D
@export var velocidade = 125.0
func _physics_process(delta):
	if on:
		var direcao = (seguir.global_position - global_position).normalized()
		global_position += direcao * velocidade * delta *1.3
