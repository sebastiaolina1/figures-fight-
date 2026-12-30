extends Area2D

func _ready():
	position.x = randi_range(25,1200)
	position.y= randi_range(-200,-500)
func _process(_delta: float) -> void:
	position.y+=5
	if position.y >700:
		position.y = randi_range(-200,-500)
		position.x = randi_range(25,1200)
func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		body.dano(15)
		position.y = randi_range(-200,-500)
		position.x = randi_range(25,1200)
