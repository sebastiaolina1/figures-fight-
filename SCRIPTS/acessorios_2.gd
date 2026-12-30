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
@export var Superman : Sprite2D
@export var chooseSuperman :Sprite2D
@export var Geometry: Sprite2D
@export var chooseGeometry :Sprite2D
@export var Pirata: Sprite2D
@export var choosePirata :Sprite2D
@export var chooses_laranja : Array[Sprite2D]
func _ready():
	
	origem = position
	destino = position

func _process(delta):
	if Global.color2 == 1:
		for h in chooses_laranja:
			h.hide()
	else:
		for h in chooses_laranja:
			h.show()
	if Global.skin2 == 1:
		Chapeu.hide()
		Nerd.hide()
		chooseChapeu.hide()
		chooseNerd.hide()
		Cabeludo.hide()
		chooseCabeludo.hide()
		Palhaço.hide()
		choosePalhaço.hide()
		Smile.hide()
		chooseSmile.hide()
		chooseGeometry.hide()
		Geometry.hide()
		choosePirata.hide()
		Pirata.hide()
		Superman.hide()
		chooseSuperman.hide()
	if Global.skin2 == 2:
		chooseChapeu.show()
		chooseNerd.hide()
		Chapeu.show()
		Nerd.hide()
		Cabeludo.hide()
		chooseCabeludo.hide()
		choosePalhaço.hide()
		Palhaço.hide()
		Smile.hide()
		chooseSmile.hide()
		chooseGeometry.hide()
		Geometry.hide()
		choosePirata.hide()
		Pirata.hide()
		Superman.hide()
		chooseSuperman.hide()
	if Global.skin2 == 3:
		chooseChapeu.hide()
		chooseNerd.show()
		Chapeu.hide()
		Nerd.show()
		Cabeludo.hide()
		chooseCabeludo.hide()
		Palhaço.hide()
		choosePalhaço.hide()
		Smile.hide()
		chooseSmile.hide()
		chooseGeometry.hide()
		Geometry.hide()
		choosePirata.hide()
		Pirata.hide()
		Superman.hide()
		chooseSuperman.hide()
	if Global.skin2 == 4:
		chooseChapeu.hide()
		chooseNerd.hide()
		Chapeu.hide()
		Nerd.hide()
		Cabeludo.show()
		chooseCabeludo.show()
		Palhaço.hide()
		choosePalhaço.hide()
		Smile.hide()
		chooseSmile.hide()
		chooseGeometry.hide()
		Geometry.hide()
		choosePirata.hide()
		Pirata.hide()
		Superman.hide()
		chooseSuperman.hide()
	if Global.skin2 == 5:
		chooseChapeu.hide()
		chooseNerd.hide()
		Chapeu.hide()
		Nerd.hide()
		Cabeludo.hide()
		chooseCabeludo.hide()
		choosePalhaço.show()
		Palhaço.show()
		Smile.hide()
		chooseSmile.hide()
		chooseGeometry.hide()
		Geometry.hide()
		choosePirata.hide()
		Pirata.hide()
		Superman.hide()
		chooseSuperman.hide()
	if Global.skin2 == 6:
		Smile.show()
		chooseSmile.show()
		chooseChapeu.hide()
		chooseNerd.hide()
		Chapeu.hide()
		Nerd.hide()
		Cabeludo.hide()
		chooseCabeludo.hide()
		choosePalhaço.hide()
		Palhaço.hide()
		chooseGeometry.hide()
		Geometry.hide()
		choosePirata.hide()
		Pirata.hide()
		Superman.hide()
		chooseSuperman.hide()
	if Global.skin2 == 7:
		Smile.hide()
		chooseSmile.hide()
		chooseChapeu.hide()
		chooseNerd.hide()
		Chapeu.hide()
		Nerd.hide()
		Cabeludo.hide()
		chooseCabeludo.hide()
		choosePalhaço.hide()
		Palhaço.hide()
		chooseGeometry.hide()
		Geometry.hide()
		choosePirata.hide()
		Pirata.hide()
		Superman.show()
		chooseSuperman.show()
	if Global.skin2 == 8:
		chooseGeometry.hide()
		Geometry.hide()
		choosePirata.show()
		Pirata.show()
		Superman.hide()
		chooseSuperman.hide()
		Smile.hide()
		chooseSmile.hide()
		chooseChapeu.hide()
		chooseNerd.hide()
		Chapeu.hide()
		Nerd.hide()
		Cabeludo.hide()
		chooseCabeludo.hide()
		choosePalhaço.hide()
		Palhaço.hide()
	if Global.skin2 == 9:
		chooseGeometry.show()
		Geometry.show()
		choosePirata.hide()
		Pirata.hide()
		Superman.hide()
		chooseSuperman.hide()
		Smile.hide()
		chooseSmile.hide()
		chooseChapeu.hide()
		chooseNerd.hide()
		Chapeu.hide()
		Nerd.hide()
		Cabeludo.hide()
		chooseCabeludo.hide()
		choosePalhaço.hide()
		Palhaço.hide()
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
		destino = origem - Vector2(430, 0)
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


func SUPERMAN() -> void:
	sound.play() 
	if Global.skin2 == 7:
		Global.skin2 = 1
	else:
		Global.skin2 = 7


func PIRATA() -> void:
	sound.play() 
	if Global.skin2 == 8:
		Global.skin2 = 1
	else:
		Global.skin2 = 8
	
func GEOMETRY() -> void:
	sound.play() 
	if Global.skin2 == 9:
		Global.skin2 = 1
	else:
		Global.skin2 = 9
