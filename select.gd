extends Node2D
@export var START : Node2D
@export var MENU : Node2D
@export var MENUU : Node2D
@export var sound : AudioStreamPlayer2D
@export var GAME : Node2D
@export var MAPA2 : Node2D
@export var CLOUDS : Node2D
@export var PLAYER1: CharacterBody2D
@export var PLAYER2: CharacterBody2D
func _on_button_pressed():
	sound.play()
	START.hide()
	MENU.show()


func _on_button_button_down():
	MENU.out()
	play()
	sound.play()
func play():
	if Global.map==1:
		hide()
		GAME.show()
		PLAYER1.show()
		PLAYER2.show()
		GAME.process_mode = Node.PROCESS_MODE_INHERIT
		CLOUDS.restart()
		PLAYER1.new()
	else:
		GAME.hide()
		GAME.process_mode = Node.PROCESS_MODE_DISABLED
	if Global.map==2:
		hide()
		MAPA2.show()
		PLAYER1.show()
		PLAYER2.show()
		MAPA2.process_mode = Node.PROCESS_MODE_INHERIT
		PLAYER1.new()
	else:
		MAPA2.hide()
		MAPA2.process_mode = Node.PROCESS_MODE_DISABLED
