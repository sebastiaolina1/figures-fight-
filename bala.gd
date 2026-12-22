extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.name == "PLAYER 1":
		body.dano(15)
		hide()
	if body.name == "PLAYER 2":
		body.dano(15)
		hide()
