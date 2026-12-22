extends Area2D

func _on_body_entered(body) :
	if body.name == "PLAYER 2":
		body.dano(10)
