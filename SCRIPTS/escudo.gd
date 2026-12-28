extends Area2D

@export var domo : Sprite2D
func Show():
	domo.show()
	print("LÓ")

func _on_body_entered(body):
	if body.name == "NOTAS" || body.name == "NOTAS2" || body.name == "NOTAS3" || body.name == "NOTAS4"|| body.name == "NOTA" || body.name == "NOTA2" || body.name == "NOTA3" || body.name == "NOTA4" :
		body.hide() 
