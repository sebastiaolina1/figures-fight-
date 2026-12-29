extends AnimatableBody2D

@export var VELOCIDADE = 30
@export var INCLINACAO = 80
var left = 0
var right = 0
var alvo = 0.0

func _physics_process(delta: float) -> void:
	if left > right:
		alvo = INCLINACAO * left
	elif right > left:
		alvo = -INCLINACAO * right
	else:
		alvo = 0.0
	print(alvo)
	if left > 0 or right > 0:
		var direcao = Vector2.ZERO
		if left > right:
			direcao = Vector2.LEFT
		elif right > left:
			direcao = Vector2.RIGHT
		position += VELOCIDADE * direcao * delta
	if position.x >900:
		position.x = 900
	if position.x <250:
		position.x = 250
func _on_left_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		left += 1

func _on_left_body_exited(body: Node2D) -> void:
	if body is CharacterBody2D:
		left -= 1

func _on_right_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		right += 1

func _on_right_body_exited(body: Node2D) -> void:
	if body is CharacterBody2D:
		right -= 1
