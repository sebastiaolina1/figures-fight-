extends Area2D
@export var PLAYER1 : CharacterBody2D
@export var carregado :Sprite2D
var dan = 10
var cura = 8
func _on_body_entered(body) :
	if body.name == "PLAYER 2":
		body.dano(dan)
		PLAYER1.cura(cura)
