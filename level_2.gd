extends Node2D
var l
@onready var label=$canvas/Label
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
			get_tree().change_scene_to_file("res://level3.tscn")
func _on_p_1_body_entered(body:CharacterBody2D) -> void:
	died()
func _on_lazer_light_body_entered(body: CharacterBody2D) -> void:
	died()
func _on_p_3_body_entered(body:CharacterBody2D) -> void:
	died()
func _on_p_4_body_entered(body:CharacterBody2D) -> void:
	died()
func _on_final_point_body_entered(body: Node2D) -> void:
	get_tree().paused=true
	label.visible=true
	label.text="LEVEL COMPLETED PRESS ENTER FOR NEXT LEVEL"
	label.position=Vector2(100,100)
func died():
	get_tree().paused=true
	label.visible=true
	label.text="Player died press R to restart"
	label.position=Vector2(100,100)
func _on_checkpoint_3_body_entered(body:CharacterBody2D) -> void:
	var path=get_tree().current_scene.scene_file_path
	var checkpointpos=Vector2(314.0,324.0)
	GameManager.write(path,checkpointpos)
func _on_checkpoint_4_body_entered(body:CharacterBody2D) -> void:
	var path=get_tree().current_scene.scene_file_path
	var checkpointpos=Vector2(43.0,310.0)
	GameManager.write(path,checkpointpos)
func _on_checkpoint_5_body_entered(body: Node2D) -> void:
	var path=get_tree().current_scene.scene_file_path
	var checkpointpos=Vector2(906.0,298.0)
	GameManager.write(path,checkpointpos)
