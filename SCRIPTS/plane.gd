extends Sprite2D

@export var amplitude = 15.0
@export var velocidade = 0.5
var posicao_inicial: float
var posicao_inicialx: float
func _ready():
	posicao_inicial = position.y
	posicao_inicialx = position.x

func _process(_delta):
	position.y = posicao_inicial+sin(Time.get_ticks_msec()/1000.0*velocidade)*amplitude
	position.x = posicao_inicialx+sin(Time.get_ticks_msec()/1000.0*velocidade)*amplitude/2
