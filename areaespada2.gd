extends Area2D

func _on_body_entered(body) :
	if body.name == "PLAYER 1":
		body.dano(10)
