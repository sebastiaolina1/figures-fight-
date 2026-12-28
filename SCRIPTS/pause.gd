extends Node2D

@export var menu : Button
@export var SELECT : PackedScene
@export var chef : Node2D
@export var PLAYER1 : CharacterBody2D
@export var PLAYER2 : CharacterBody2D
func _ready():
	menu.hide()
	process_mode = Node.PROCESS_MODE_ALWAYS

func _process(delta):
	if Input.is_action_just_pressed("ui_cancel"):
		if PLAYER1.process_mode == Node.PROCESS_MODE_DISABLED:
			return
		if get_tree().paused:
			menu.hide()
			get_tree().paused = false
		else:
			menu.show()
			get_tree().paused = true

func _on_button_pressed():
	if SELECT == null:
		print("Nenhuma cena foi selecionada!")
		return
	PLAYER1.process_mode = Node.PROCESS_MODE_DISABLED
	PLAYER2.process_mode = Node.PROCESS_MODE_DISABLED
	get_tree().paused = false
	chef.menu()
	menu.hide()
