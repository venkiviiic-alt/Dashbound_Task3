extends Node2D
@onready var text=$canvas/Label
var l
func _ready() -> void:
	GameManager.show()
func _process(delta: float) -> void:
	if get_tree().paused:
		if Input.is_action_just_pressed("restart"):
			get_tree().paused=false
			l=GameManager.died()
			if l==0:
				GameManager.initalWrite()
				GameManager.reset()
				get_tree().change_scene_to_file("res://level1.tscn")
			else:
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
func _on_checkpoint_1_body_entered(body:CharacterBody2D) -> void:
	var path=get_tree().current_scene.scene_file_path
	var checkpointpos=Vector2(518.0,323.0)
	GameManager.write(path,checkpointpos)
func _on_checkpoint_2_body_entered(body:CharacterBody2D) -> void:
	var path=get_tree().current_scene.scene_file_path
	var checkpointpos=Vector2(1031.0,371.0)
	GameManager.write(path,checkpointpos)
