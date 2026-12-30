extends Sprite2D

var posicao_inicial : Vector2
var posicao_final : Vector2
var tween : Tween

func _ready():
	posicao_inicial = position
	posicao_final = position + Vector2(800, 0)
