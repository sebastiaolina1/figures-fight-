extends Sprite2D

var posicao_inicial : Vector2
var posicao_final : Vector2
var tween : Tween
var velocidade = 4
func _ready():
	posicao_inicial = position
	posicao_final = position + Vector2(-1200, 0)
	tween = create_tween()
	tween.set_loops()
	tween.tween_property(self, "position", posicao_final, velocidade)
	tween.tween_property(self, "position", posicao_inicial, velocidade)
