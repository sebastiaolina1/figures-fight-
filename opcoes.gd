extends CanvasLayer

@export var sound : AudioStreamPlayer2D
var a = 1
func _ready():
	hide()
func _on_button_pressed() -> void:
	sound.play()
	if a == 1:
		a=0
		show()
	else:
		a=1
		hide()


func _on_out_pressed() -> void:
	sound.play()
	if a == 1:
		a=0
		show()
	else:
		a=1
		hide()
