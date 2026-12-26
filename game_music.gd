extends Node2D

@onready var texto : Label = $Label
@export var sound : AudioStreamPlayer2D
@onready var botton : Sprite2D = $button
@export var volume : AudioStreamPlayer2D
var VALUE = 50
var press = false
var mouse_anterior = 0.0
func _process(_delta):
	VALUE = clamp(VALUE, 0, 100)
	botton.position.x = 80 + (VALUE * 4.5)
	texto.text  = str(roundi(VALUE))
	volume.volume_db = linear_to_db(float(VALUE) / 100.0) if VALUE > 0 else -80
	if press:
		var mouse_atual = get_global_mouse_position().x
		VALUE += (mouse_atual - mouse_anterior) / 4.5
		mouse_anterior = mouse_atual
func _on_less_pressed():
	VALUE -= 2
func _on_plus_pressed():
	VALUE += 2
func _on_button_button_down() -> void:
	press = true
	mouse_anterior = get_global_mouse_position().x
func _on_button_button_up() -> void:
	press = false
