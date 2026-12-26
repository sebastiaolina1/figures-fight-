extends Node2D

@onready var MENU = $GAME
@onready var GAME = $MENU
@onready var CLOUDS = $MENU/CLOUDS
@export var PLAYER1 : CharacterBody2D
@export var PLAYER2 : CharacterBody2D
var playing = false
func _ready():
	MENU.show()
	GAME.hide()
	GAME.process_mode = Node.PROCESS_MODE_DISABLED
func menu():
	MENU.show()
	GAME.hide()
	PLAYER1.hide()
	PLAYER2.hide()
	GAME.process_mode = Node.PROCESS_MODE_DISABLED

func retry():
	CLOUDS.restart()
func play():
	MENU.hide()
	GAME.show()
	PLAYER1.show()
	PLAYER2.show()
	GAME.process_mode = Node.PROCESS_MODE_INHERIT
	CLOUDS.restart()
	PLAYER1.new()
