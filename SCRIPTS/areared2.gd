extends Area2D

@export var father : Node2D
func _on_body_entered(body):
	if body.name == "PLAYER 1":
		body.dano(20)
		father.on = false
		hide()
