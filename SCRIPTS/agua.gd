extends Area2D

var damage = 5 
func _on_body_entered(body):
	if body is CharacterBody2D:
		body.afogou(damage)

func _on_body_exited(body: Node2D) -> void:
		if body is CharacterBody2D:
			body.fora()
