extends Node2D

@onready var ON : Sprite2D = $ON
@onready var OFF : Sprite2D = $OFF
@export var agua : Area2D
@export var sound : AudioStreamPlayer2D
var who = 0

func _on_button_pressed():
	sound.play()
	who+=1
	if(who==2):
		who = 0
	if who == 1:
		agua.damage=100
		ON.show()
		OFF.hide()
	else:
		agua.damage = 5
		ON.hide()
		OFF.show()
