extends Node2D

var destino: Vector2
var arrastando = false
var origem: Vector2
@export var Chapeu :Sprite2D
@export var Cabeludo :Sprite2D
@export var Palhaço : Sprite2D
@export var choosePalhaço : Sprite2D
@export var chooseCabeludo :Sprite2D
@export var Nerd : Sprite2D
@export var chooseChapeu :Sprite2D
@export var chooseNerd : Sprite2D
@export var sound : AudioStreamPlayer2D
@export var button : Button
@export var barra : Node2D
@export var Smile : Sprite2D
@export var chooseSmile : Sprite2D
func _ready():
	
	origem = position
	destino = position

func _process(delta):
	if Global.skin2 == 1:
		Chapeu.hide()
		Nerd.hide()
		chooseChapeu.hide()
		chooseNerd.hide()
		chooseCabeludo.hide()
		Cabeludo.hide()
		Palhaço.hide()
		choosePalhaço.hide()
		Smile.hide()
		chooseSmile.hide()
	if Global.skin2 == 2:
		chooseChapeu.show()
		Chapeu.show()
		chooseNerd.hide()
		Nerd.hide()
		chooseCabeludo.hide()
		Cabeludo.hide()
		Palhaço.hide()
		choosePalhaço.hide()
		Smile.hide()
		chooseSmile.hide()
	if Global.skin2 == 3:
		chooseChapeu.hide()
		chooseNerd.show()
		Nerd.show()
		Chapeu.hide()
		chooseCabeludo.hide()
		Cabeludo.hide()
		Palhaço.hide()
		choosePalhaço.hide()
		Smile.hide()
		chooseSmile.hide()
	if Global.skin2 == 4:
		chooseChapeu.hide()
		chooseNerd.hide()
		chooseCabeludo.show()
		Cabeludo.show()
		Chapeu.hide()
		Nerd.hide()
		Palhaço.hide()
		choosePalhaço.hide()
		Smile.hide()
		chooseSmile.hide()
	if Global.skin2== 5:
		chooseChapeu.hide()
		Chapeu.hide()
		chooseCabeludo.hide()
		Cabeludo.hide()
		Nerd.hide()
		chooseNerd.hide()
		Palhaço.show()
		choosePalhaço.show()
		Smile.hide()
		chooseSmile.hide()
	if Global.skin2== 6:
		chooseChapeu.hide()
		Chapeu.hide()
		chooseCabeludo.hide()
		Cabeludo.hide()
		Nerd.hide()
		chooseNerd.hide()
		Palhaço.hide()
		choosePalhaço.hide()
		Smile.show()
		chooseSmile.show()
	if Input.is_action_just_pressed("ui_cancel"):
		OUT()
	if arrastando:
		position = position.lerp(destino, 10 * delta)

		if position.distance_to(destino) < 0.5:
			position = destino
			arrastando = false

func _on_button_pressed():
	if Global.menu2 == 0:
		Global.menu2 = 2
		button.visible = true
		sound.play()
		destino = origem - Vector2(275, 0)
		arrastando = true
func OUT() -> void:
	if Global.menu2 == 2:
		Global.menu2 = 0
		button.visible = false
		sound.play()
		destino = origem
		arrastando = true

func NERD():
	sound.play()
	if Global.skin2 == 3:
		Global.skin2 = 1
	else:
		Global.skin2 = 3
func CHAPEU():
	sound.play() 
	if Global.skin2 == 2:
		Global.skin2 = 1
	else:
		Global.skin2 = 2


func CABELUDO():
	sound.play() 
	if Global.skin2 == 4:
		Global.skin2 = 1
	else:
		Global.skin2 = 4


func PALHAÇO():
	sound.play() 
	if Global.skin2 == 5:
		Global.skin2 = 1
	else:
		Global.skin2 = 5


func SMILE() -> void:
	sound.play() 
	if Global.skin2 == 6:
		Global.skin2 = 1
	else:
		Global.skin2 = 6
