extends MeshInstance2D

@export var distancia := 8.0

func _process(delta):
	var direcao = get_global_mouse_position() - global_position
	direcao = direcao.normalized()

	position = direcao * distancia
