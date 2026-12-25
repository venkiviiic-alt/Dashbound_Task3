extends Node
var l
@onready var text=$canvas/Label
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
		if Input.is_action_just_pressed("quit"):
			get_tree().quit()
func _on_spike_1_body_entered(body:CharacterBody2D) -> void:
	get_tree().paused=true
	died()
func _on_lazer_body_entered(body:CharacterBody2D) -> void:
	get_tree().paused=true
	died()
func _on_spike_2_body_entered(body:CharacterBody2D) -> void:
	get_tree().paused=true
	died()
func _on_spike_3_body_entered(body:CharacterBody2D) -> void:
	get_tree().paused=true
	died()
func _on_endportal_body_entered(body:CharacterBody2D) -> void:
	get_tree().paused=true
	text.text="Game Over Press ESC to quit"
	text.position=Vector2(150,200)
	GameManager.initalWrite()
func died():
	text.visible=true
	text.text="Character Died press R to restart"
	text.position=Vector2(150,200)
func _on_checkpoint_1_body_entered(body:CharacterBody2D) -> void:
	var path=get_tree().current_scene.scene_file_path
	var pos=Vector2(4.0,241.0)
	GameManager.write(path,pos)
func _on_checkpoint_2_body_entered(body:CharacterBody2D) -> void:
	var path=get_tree().current_scene.scene_file_path
	var pos=Vector2(408.0,131.0)
	GameManager.write(path,pos)
