extends Area2D
@export var father : Node2D
func _on_body_entered(body):
	if body.name == "PLAYER 2":
		body.dano(10)
	if body is StaticBody2D:
		father.on = false
