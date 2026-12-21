extends StaticBody2D
@onready var label=$text/Label
@onready var player=$player
func disp():
	label.visible=true
	label.text="
	label.position=Vector2(150,144)
	player.ending()
