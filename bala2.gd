extends Area2D
var can = true
func _on_body_entered(body: Node2D) -> void:
	if body.name == "PLAYER 1":
		body.dano(17)
		hide()
	if body.name == "PLAYER 2":
		body.dano(17)
		hide()
	if body is RigidBody2D and !can:
		hide()
		if body is AnimatableBody2D and !can:
			hide()
func pode(x):
	can = x
