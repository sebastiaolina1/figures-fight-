extends Node2D
@export var START : Node2D
@export var MENU : Node2D
@export var MAPA3 : Node2D
@export var MAPA6 : Node2D
@export var MENUU : Node2D
@export var sound : AudioStreamPlayer2D
@export var GAME : Node2D
@export var MAPA2 : Node2D
@export var MAPA5 : Node2D
@export var CLOUDS : Node2D
@export var MAPA4 : Node2D
@export var PLAYER1: CharacterBody2D
@export var PLAYER2: CharacterBody2D
@export var plataforma : AnimatableBody2D

func _on_button_pressed():
	sound.play()
	START.hide()
	MENU.show()
func _ready():
	PLAYER1.process_mode = Node.PROCESS_MODE_DISABLED
	PLAYER2.process_mode = Node.PROCESS_MODE_DISABLED
func _on_button_button_down():
	MENU.out()
	play()
	sound.play()
	PLAYER2.process_mode = Node.PROCESS_MODE_INHERIT
	PLAYER1.process_mode = Node.PROCESS_MODE_INHERIT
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
	if Global.map==3:
		plataforma.mover()
		hide()
		MAPA3.show()
		PLAYER1.show()
		PLAYER2.show()
		MAPA3.process_mode = Node.PROCESS_MODE_INHERIT
		PLAYER1.new()
	else:
		plataforma.voltar()
		MAPA3.hide()
		MAPA3.process_mode = Node.PROCESS_MODE_DISABLED
	if Global.map==4:
		hide()
		MAPA4.show()
		PLAYER1.show()
		PLAYER2.show()
		MAPA4.process_mode = Node.PROCESS_MODE_INHERIT
		PLAYER1.new()
	else:
		MAPA4.hide()
		MAPA4.process_mode = Node.PROCESS_MODE_DISABLED
	if Global.map==5:
		hide()
		MAPA5.show()
		PLAYER1.show()
		PLAYER2.show()
		MAPA5.process_mode = Node.PROCESS_MODE_INHERIT
		PLAYER1.new()
	else:
		MAPA5.hide()
		MAPA5.process_mode = Node.PROCESS_MODE_DISABLED
	if Global.map==6:
		hide()
		MAPA6.show()
		PLAYER1.show()
		PLAYER2.show()
		MAPA6.process_mode = Node.PROCESS_MODE_INHERIT
		PLAYER1.new()
	else:
		MAPA6.hide()
		MAPA6.process_mode = Node.PROCESS_MODE_DISABLED
	
