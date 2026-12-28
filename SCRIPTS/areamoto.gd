extends Area2D

var on : bool = false
var time = 0
var x = 3
@export var ENEMY : CharacterBody2D
func _on_body_entered(body) :
	if body.name == "PLAYER 2":
		on = true
func _on_body_exited(body: Node2D):
	if body.name == "PLAYER 2":
		on = false
func _process(delta):
	time+=1
	if(time >= 10):
		time = 0
	if(on && time == 4):
		ENEMY.dano(x)
