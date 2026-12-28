extends Node2D

@export var really :CanvasLayer
@export var opcoes : CanvasLayer
@export var sound : AudioStreamPlayer2D
func _on_button_pressed():
	opcoes.hide()
	really.show()
	sound.play()

func _on_button_button_down() -> void:
	get_tree().quit()
	sound.play()

func NO() -> void:
	opcoes.show()
	really.hide()
	sound.play()
