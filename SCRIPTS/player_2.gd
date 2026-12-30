extends Node2D

var destino: Vector2
var arrastando = false
var origem: Vector2
@export var sound : AudioStreamPlayer2D
@export var button : Button
@export var barra : Node2D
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
	if Input.is_action_just_pressed("ui_cancel"):
		OUT()
	if arrastando:
		position = position.lerp(destino, 10 * delta)

		if position.distance_to(destino) < 0.5:
			position = destino
			arrastando = false

func _on_button_2_pressed() -> void:
	if Global.menu2 ==0:
		Global.menu2 = 1
		button.visible = true
		sound.play()
		destino = origem - Vector2(425, 0)
		arrastando = true

func OUT() -> void:
	if Global.menu2 == 1:
		Global.menu2 = 0
		button.visible = false
		sound.play()
		destino = origem
		arrastando = true
