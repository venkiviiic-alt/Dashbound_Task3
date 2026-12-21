extends Node2D
@onready var text=$canvas/Label
func _ready() -> void:
	pass
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("restart"):
		get_tree().paused=false
		get_tree().reload_current_scene()
	if Input.is_action_just_pressed("next"):
		get_tree().paused=false
		get_tree().change_scene_to_file("res://level2.tscn")
func _on_p_1_body_entered(body:CharacterBody2D) -> void:
	get_tree().paused=true
	died()
func _on_area_2d_body_entered(body:CharacterBody2D) -> void:
	get_tree().paused=true
	died()
func _on_area_2d_2_body_entered(body:CharacterBody2D) -> void:
	get_tree().paused=true
	died()
func _on_p_3_body_entered(body:CharacterBody2D) -> void:
	get_tree().paused=true
	died()
func _on_endpoint_body_entered(body:CharacterBody2D) -> void:
	get_tree().paused=true
	text.visible=true
	text.text="LEVEL COMPLETED PRESS ENTER FOR NEXT LEVEL"
	text.position=Vector2(100,100)
func died():
	text.visible=true
	text.text="Character Died press R to restart"
	text.position=Vector2(150,200)
