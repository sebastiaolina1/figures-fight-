extends AnimatableBody2D

@export var velocidade = 8
@export var plataforma2 : AnimatableBody2D
var posicao_inicial : Vector2
var posicao_final : Vector2
var tween : Tween

func _ready():
	posicao_inicial = position
	posicao_final = position + Vector2(800, 0)

func mover():
	if tween:
		tween.kill()
	plataforma2.mover()
	tween = create_tween()
	tween.set_loops()
	tween.tween_property(self, "position", posicao_final, velocidade)
	tween.tween_property(self, "position", posicao_inicial, velocidade)

func voltar():
	if tween:
		tween.kill()
	plataforma2.voltar()
	tween = create_tween()
	tween.tween_property(self, "position", posicao_inicial, 0)
