extends Node2D
var end=false
@onready var label=$canvas/Label
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("restart"):
		if get_tree().paused:
			get_tree().paused=false
			get_tree().reload_current_scene()
	if end:
		label.visible=true
		label.text="GAME OVER PRESS ESC TO QUIT"
		label.position=Vector2(100,100)
		if Input.is_action_just_pressed("quit"):
			get_tree().quit()
		
func _on_p_1_body_entered(body:CharacterBody2D) -> void:
	died()
func _on_lazer_light_body_entered(body: CharacterBody2D) -> void:
	died()
func _on_p_3_body_entered(body:CharacterBody2D) -> void:
	died()
func _on_p_4_body_entered(body:CharacterBody2D) -> void:
	died()
func _on_final_point_body_entered(body: Node2D) -> void:
	end=true
func died():
	get_tree().paused=true
	label.visible=true
	label.text="Player died press R to restart"
	label.position=Vector2(100,100)
