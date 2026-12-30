extends Node2D

var destino: Vector2
var arrastando = false
var origem: Vector2
@export var barra : Node2D
@export var Smile : Sprite2D
@export var chooseSmile : Sprite2D
@export var palhaço : Sprite2D
@export var choosePalhaço : Sprite2D
@export var Cabeludo :Sprite2D
@export var chooseCabeludo :Sprite2D
@export var Chapeu :Sprite2D
@export var Nerd : Sprite2D
@export var chooseChapeu :Sprite2D
@export var chooseNerd : Sprite2D
@export var sound : AudioStreamPlayer2D
@export var button : Button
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
	if Global.color1 == 1:
		for h in chooses_laranja:
			h.hide()
	else:
		for h in chooses_laranja:
			h.show()
	if Global.skin1 == 1:
		Chapeu.hide()
		Nerd.hide()
		chooseChapeu.hide()
		chooseNerd.hide()
		Cabeludo.hide()
		chooseCabeludo.hide()
		palhaço.hide()
		choosePalhaço.hide()
		Smile.hide()
		chooseSmile.hide()
		chooseGeometry.hide()
		Geometry.hide()
		choosePirata.hide()
		Pirata.hide()
		Superman.hide()
		chooseSuperman.hide()
	if Global.skin1 == 2:
		chooseChapeu.show()
		chooseNerd.hide()
		Chapeu.show()
		Nerd.hide()
		Cabeludo.hide()
		chooseCabeludo.hide()
		choosePalhaço.hide()
		palhaço.hide()
		Smile.hide()
		chooseSmile.hide()
		chooseGeometry.hide()
		Geometry.hide()
		choosePirata.hide()
		Pirata.hide()
		Superman.hide()
		chooseSuperman.hide()
	if Global.skin1 == 3:
		chooseChapeu.hide()
		chooseNerd.show()
		Chapeu.hide()
		Nerd.show()
		Cabeludo.hide()
		chooseCabeludo.hide()
		palhaço.hide()
		choosePalhaço.hide()
		Smile.hide()
		chooseSmile.hide()
		chooseGeometry.hide()
		Geometry.hide()
		choosePirata.hide()
		Pirata.hide()
		Superman.hide()
		chooseSuperman.hide()
	if Global.skin1 == 4:
		chooseChapeu.hide()
		chooseNerd.hide()
		Chapeu.hide()
		Nerd.hide()
		Cabeludo.show()
		chooseCabeludo.show()
		palhaço.hide()
		choosePalhaço.hide()
		Smile.hide()
		chooseSmile.hide()
		chooseGeometry.hide()
		Geometry.hide()
		choosePirata.hide()
		Pirata.hide()
		Superman.hide()
		chooseSuperman.hide()
	if Global.skin1 == 5:
		chooseChapeu.hide()
		chooseNerd.hide()
		Chapeu.hide()
		Nerd.hide()
		Cabeludo.hide()
		chooseCabeludo.hide()
		choosePalhaço.show()
		palhaço.show()
		Smile.hide()
		chooseSmile.hide()
		chooseGeometry.hide()
		Geometry.hide()
		choosePirata.hide()
		Pirata.hide()
		Superman.hide()
		chooseSuperman.hide()
	if Global.skin1 == 6:
		Smile.show()
		chooseSmile.show()
		chooseChapeu.hide()
		chooseNerd.hide()
		Chapeu.hide()
		Nerd.hide()
		Cabeludo.hide()
		chooseCabeludo.hide()
		choosePalhaço.hide()
		palhaço.hide()
		chooseGeometry.hide()
		Geometry.hide()
		choosePirata.hide()
		Pirata.hide()
		Superman.hide()
		chooseSuperman.hide()
	if Global.skin1 == 7:
		Smile.hide()
		chooseSmile.hide()
		chooseChapeu.hide()
		chooseNerd.hide()
		Chapeu.hide()
		Nerd.hide()
		Cabeludo.hide()
		chooseCabeludo.hide()
		choosePalhaço.hide()
		palhaço.hide()
		chooseGeometry.hide()
		Geometry.hide()
		choosePirata.hide()
		Pirata.hide()
		Superman.show()
		chooseSuperman.show()
	if Global.skin1 == 8:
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
		palhaço.hide()
	if Global.skin1 == 9:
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
		palhaço.hide()
	if Input.is_action_just_pressed("ui_cancel"):
		OUT()
	if arrastando:
		position = position.lerp(destino, 10 * delta)

		if position.distance_to(destino) < 0.5:
			position = destino
			arrastando = false

func _on_button_pressed() -> void:
	if Global.menu1 == 0:
		Global.menu1 = 2
		button.visible = true
		sound.play()
		destino = origem - Vector2(-435, 0)
		arrastando = true
func OUT() -> void:
	if Global.menu1 == 2:
		Global.menu1 = 0
		button.visible = false
		sound.play()
		destino = origem
		arrastando = true

func NERD():
	sound.play()
	if Global.skin1 == 3:
		Global.skin1 = 1
	else:
		Global.skin1 = 3
func CHAPEU():
	sound.play() 
	if Global.skin1 == 2:
		Global.skin1 = 1
	else:
		Global.skin1 = 2

func CABELUDO():
	
	sound.play() 
	if Global.skin1 == 4:
		Global.skin1 = 1
	else:
		Global.skin1 = 4


func PALHAÇO() -> void:
	sound.play() 
	if Global.skin1 == 5:
		Global.skin1 = 1
	else:
		Global.skin1 = 5


func SMILE() -> void:
	sound.play() 
	if Global.skin1 == 6:
		Global.skin1 = 1
	else:
		Global.skin1 = 6


func SUPERMAN() -> void:
	sound.play() 
	if Global.skin1 == 7:
		Global.skin1 = 1
	else:
		Global.skin1 = 7


func PIRATA() -> void:
	sound.play() 
	if Global.skin1 == 8:
		Global.skin1 = 1
	else:
		Global.skin1 = 8


func GEOMETRY() -> void:
	sound.play() 
	if Global.skin1 == 9:
		Global.skin1 = 1
	else:
		Global.skin1 = 9
