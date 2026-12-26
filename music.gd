extends Node2D

var current = 1
@onready var number : Label = $number
@onready var namee : Label = $name
@export var player : AudioStreamPlayer2D
@export var music1 : AudioStreamMP3
@export var music2 : AudioStreamMP3
@export var music3 : AudioStreamMP3
@export var music4 : AudioStreamMP3
func _process(delta):
	if current > 4:
		current = 1
	if current < 1:
		current = 4
	number.text = str(current)
	if current == 1:
		namee.text = "MONUME ARCADE\n"
		if player.stream != music1:
			player.stream = music1
			player.play()

	if current == 2:
		namee.text = "SNEAKY SNITCH"
		if player.stream != music2:
			player.stream = music2
			player.play()

	if current == 3:
		namee.text = "MONKEYS SPINNING MONKEYS"
		if player.stream != music3:
			player.stream = music3
			player.play()


	if current == 4:
		namee.text = "VODEVIL"
		if player.stream != music4:
			player.stream = music4
			player.play()
func PLUS() -> void:
	current += 1
func LESS() -> void:
	current -= 1
