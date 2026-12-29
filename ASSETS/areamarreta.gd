extends Area2D




func _on_body_entered(body: Node2D) -> void:
	if body.name == "PLAYER 2":
		body.dano(20)
