extends Node2D


@export var sound : AudioStreamPlayer2D
@export var Skymap : Sprite2D
@export var Lockedmap : Sprite2D
@export var Watermap : Sprite2D
@export var Planmap : Sprite2D
@export var Vulcanmap : Sprite2D
@export var Airplanemap : Sprite2D
var map = 3
func _on_button_pressed():
	sound.play()
	map -=1

func _on_button_2_pressed() -> void:
	sound.play()
	map +=1
func _process(_delta):
	if map >=7:
		map = 1
	if map <=0:
		map = 6
	if map==1:
		Skymap.show()
		Global.map = 1
	else:
		Skymap.hide()
	if map == 2:
		Global.map=2
		Lockedmap.show()
	else:
		Lockedmap.hide()
	if map == 3:
		Global.map=3
		Watermap.show()
	else:
		Watermap.hide()
	if map == 4:
		Global.map=4
		Planmap.show()
	else:
		Planmap.hide()
	if map == 5:
		Global.map=5
		Vulcanmap.show()
	else:
		Vulcanmap.hide()
	if map == 6:
		Global.map=6
		Airplanemap.show()
	else:
		Airplanemap.hide()
