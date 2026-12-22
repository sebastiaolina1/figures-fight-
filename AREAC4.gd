extends Area2D

@export var Cloud: Sprite2D
@export var Cloud_pressed: Sprite2D

var players_inside = 0

func _on_body_entered(body):
	if body.name == "PLAYER 1" || body.name == "PLAYER 2":
		players_inside += 1
		Cloud_pressed.show()
		Cloud.hide()

func _on_body_exited(body):
	if body.name == "PLAYER 1" || body.name == "PLAYER 2":
		players_inside -= 1

		if players_inside <= 0:
			players_inside = 0
			Cloud_pressed.hide()
			Cloud.show()
