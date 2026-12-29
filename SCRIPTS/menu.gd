extends Node2D

@export var inicial : Node2D
@export var MAIN : PackedScene
@export var player1 : Sprite2D
@export var player2 : Sprite2D
@export var choose1 : Sprite2D
@export var choose2 : Sprite2D
@export var choose3 : Sprite2D
@export var choose4 : Sprite2D
@export var choose5 : Sprite2D
@export var choose6 : Sprite2D
@export var choose7 : Sprite2D
@export var choose8 : Sprite2D
@export var choose9 : Sprite2D
@export var choose10 : Sprite2D
@export var choose7_sprite : Sprite2D
@export var choose6_sprite : Sprite2D
@export var choose8_sprite : Sprite2D
@export var choose9_sprite : Sprite2D
@export var choose10_sprite : Sprite2D
@export var choose12 : Sprite2D
@export var choose22 : Sprite2D
@export var choose32 : Sprite2D
@export var choose42 : Sprite2D
@export var choose52 : Sprite2D
@export var choose62 : Sprite2D
@export var choose72 : Sprite2D
@export var choose82 : Sprite2D
@export var choose92 : Sprite2D
@export var choose102 : Sprite2D
@export var GAME : Node2D
@export var choose6_sprite2 : Sprite2D
@export var choose7_sprite2 : Sprite2D
@export var choose2_sprite: Sprite2D
@export var choose3_sprite : Sprite2D
@export var choose4_sprite : Sprite2D
@export var choose5_sprite : Sprite2D
@export var choose2_sprite2: Sprite2D
@export var choose3_sprite2 : Sprite2D
@export var choose4_sprite2 : Sprite2D
@export var choose5_sprite2 : Sprite2D
@export var choose8_sprite2 : Sprite2D
@export var choose9_sprite2 : Sprite2D
@export var choose10_sprite2 : Sprite2D
@export var sound : AudioStreamPlayer2D
@export var Player1 : Script
@export var Player2 : Script
var chosed = 1
var chosed2 = 1
func _ready():
	choose1.show()
	choose12.show()
func _on_button_pressed(extra_arg_0):
	sound.play()
	if(extra_arg_0<10):
		if(extra_arg_0 == 1):
			choose1.show()
			chosed = 1
		else:
			choose1.hide()
		if(extra_arg_0 == 2):
			chosed=2
			choose2.show()
			choose2_sprite.show()
		else:
			choose2.hide()
			choose2_sprite.hide()
		if(extra_arg_0 == 3):
			chosed=3
			choose3.show()
			choose3_sprite.show()
		else:
			choose3.hide()
			choose3_sprite.hide()
		if(extra_arg_0 == 4):
			chosed = 4
			choose4.show()
			choose4_sprite.show()
		else:
			choose4.hide()
			choose4_sprite.hide()
		if(extra_arg_0 == 5):
			chosed = 5
			choose5.show()
			choose5_sprite.show()
		else:
			choose5.hide()
			choose5_sprite.hide()
		if(extra_arg_0 == 6):
			chosed = 6
			choose6.show()
			choose6_sprite.show()
		else:
			choose6.hide()
			choose6_sprite.hide()
		if extra_arg_0 == 7:
			chosed = 7
			choose7.show()
			choose7_sprite.show()
		else:
			choose7.hide()
			choose7_sprite.hide()
			
		if extra_arg_0 == 8:
			chosed = 8
			choose8.show()
			choose8_sprite.show()
		else:
			choose8.hide()
			choose8_sprite.hide()
		if extra_arg_0 == 9:
			chosed = 9
			choose9.show()
			choose9_sprite.show()
		else:
			choose9.hide()
			choose9_sprite.hide()
		if extra_arg_0 == -10:
			chosed = 10
			choose10.show()
			choose10_sprite.show()
		else:
			choose10.hide()
			choose10_sprite.hide()
	if(extra_arg_0>10):
		if(extra_arg_0 == 11):
			choose12.show()
			chosed2 = 1
		else:
			choose12.hide()
		if(extra_arg_0 == 22):
			chosed2=2
			choose22.show()
			choose2_sprite2.show()
		else:
			choose22.hide()
			choose2_sprite2.hide()
		if(extra_arg_0 == 33):
			chosed2=3
			choose32.show()
			choose3_sprite2.show()
		else:
			choose32.hide()
			choose3_sprite2.hide()
		if(extra_arg_0 == 44):
			chosed2 = 4
			choose42.show()
			choose4_sprite2.show()
		else:
			choose42.hide()
			choose4_sprite2.hide()
		if(extra_arg_0 == 55):
			chosed2 = 5
			choose52.show()
			choose5_sprite2.show()
		else:
			choose52.hide()
			choose5_sprite2.hide()
		if(extra_arg_0 == 66):
			chosed2 = 6
			choose62.show()
			choose6_sprite2.show()
		else:
			choose62.hide()
			choose6_sprite2.hide()
		if extra_arg_0 == 77:
			chosed2 = 7
			choose72.show()
			choose7_sprite2.show()
		else:
			choose72.hide()
			choose7_sprite2.hide()
		if extra_arg_0 == 88:
			chosed2 = 8
			choose82.show()
			choose8_sprite2.show()
		else:
			choose82.hide()
			choose8_sprite2.hide()
		if extra_arg_0 == 99:
			chosed2 = 9
			choose92.show()
			choose9_sprite2.show()
		else:
			choose92.hide()
			choose9_sprite2.hide()
		if extra_arg_0 == 1010:
			chosed2 = 10
			choose102.show()
			choose10_sprite2.show()
		else:
			choose102.hide()
			choose10_sprite2.hide()
func out():
	Global.player1 = chosed
	Global.player2 = chosed2
	

func _on_plaer_1_pressed() -> void:
	sound.play()
	if player1.visible == true:
		player1.hide()
		Global.color1= 2
	else:
		Global.color1= 1
		player1.show()

func _on_plaer_2_pressed() -> void:
	sound.play()
	if player2.visible == true:
		player2.hide()
		Global.color2= 2
	else:
		Global.color2= 1
		player2.show()
func OUT():
	hide()
	inicial.show()
