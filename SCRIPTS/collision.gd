extends Node2D

@onready var ON : Sprite2D = $ON
@onready var OFF : Sprite2D = $OFF
@export var bala1 : Area2D
@export var bala2 : Area2D
@export var sound : AudioStreamPlayer2D
var who = 0

func _on_button_pressed():
	sound.play()
	who+=1
	if(who==2):
		who = 0
	if who == 1:
		ON.show()
		OFF.hide()
		bala1.pode(false)
		bala2.pode(false)
	else:
		bala2.pode(true)
		bala1.pode(true)
		ON.hide()
		OFF.show()
