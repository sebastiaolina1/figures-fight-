extends Area2D
@export var PLAYER2 : CharacterBody2D
@export var carregado :Sprite2D
var dan = 10
var cura = 8
func _on_body_entered(body) :
	if body.name == "PLAYER 1":
		body.dano(dan)
		PLAYER2.cura(cura)
