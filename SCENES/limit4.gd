extends Area2D

@export var player1: CharacterBody2D
@export var player2: CharacterBody2D

func _on_body_entered(body):
	if body.name == "PLAYER 1":
		player1.reset()
		body.dano(5)
	elif body.name == "PLAYER 2":
		player2.reset()
		body.dano(5)
