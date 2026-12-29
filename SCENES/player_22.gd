extends Node2D


@export var sprites_laranja: Array[Sprite2D]
@export var sprites_azul: Array[Sprite2D]
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.color2 == 1:
		for h in sprites_laranja:
			h.hide()
		for h in sprites_azul:
			h.show()
	else:
		for h in sprites_azul:
			h.hide()
		for h in sprites_laranja:
			h.show()
