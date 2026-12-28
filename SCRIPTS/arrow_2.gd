extends Area2D

const SPEED = 700.0
@export var sound : AudioStreamPlayer2D
func _process(delta):
	var direcao = Vector2.RIGHT.rotated(rotation)
	position += direcao * SPEED * delta
	rotation = direcao.angle()
var can = true
func _on_body_entered(body: Node2D) -> void:
	if body.name == "PLAYER 1":
		body.dano(12)
		hide()
		sound.play()
	if body is RigidBody2D and !can:
		sound.play()
		hide()
	if body is AnimatableBody2D and !can:
		sound.play()
		hide()
func pode(x):
	can = x
