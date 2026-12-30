extends Area2D



var dano = 20
func _on_body_entered(body: Node2D) -> void:
	if body.name == "PLAYER 2":
		body.dano(dano)
