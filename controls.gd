extends CanvasLayer

@export var player1 : CharacterBody2D
func _ready():
	hide()
func _process(delta: float) -> void:
	if player1.process_mode == Node.PROCESS_MODE_INHERIT:
		show()
		$JOYSTICK1.process_mode = Node.PROCESS_MODE_INHERIT
		$JOYSTICK2.process_mode = Node.PROCESS_MODE_INHERIT
	else:
		$JOYSTICK1.process_mode = Node.PROCESS_MODE_DISABLED
		$JOYSTICK2.process_mode = Node.PROCESS_MODE_DISABLED
		hide()
