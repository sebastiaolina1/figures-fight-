extends Node2D

@onready var NOTAS : Area2D = $NOTAS
@onready var NOTAS2 : Area2D = $NOTAS2
@onready var NOTAS3 : Area2D = $NOTAS3
@onready var NOTAS4 : Area2D  = $NOTAS4
var w 
var x 
var y 
var z
func now():
	print("working7")
	w = NOTAS.global_position
	NOTAS.show()
	await get_tree().create_timer(1).timeout
	NOTAS.on = true
	NOTAS2.show()
	await get_tree().create_timer(1).timeout
	x =NOTAS2.global_position
	NOTAS3.show()
	NOTAS2.on = true
	await get_tree().create_timer(1).timeout
	y = NOTAS3.global_position
	NOTAS3.on = true
	NOTAS4.show()
	await get_tree().create_timer(1).timeout
	z=NOTAS4.global_position
	NOTAS4.on =true
	await get_tree().create_timer(10).timeout
	NOTAS.hide()
	NOTAS2.hide()
	NOTAS3.hide()
	NOTAS4.hide()
	NOTAS.global_position = w
	NOTAS2.global_position = x
	NOTAS3.global_position = y
	NOTAS4.global_position = z
