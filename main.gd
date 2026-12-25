extends Control
func _ready() -> void:
	pass
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if get_tree().current_scene.is_visible_in_tree():
		GameManager.not_show()
	else:
		GameManager.show()
func _on_button_pressed() -> void:
	GameManager.initalWrite()
	print("initial write done")
	GameManager.show()
	get_tree().change_scene_to_file("res://level1.tscn")
func _on_button_2_pressed() -> void:
	get_tree().quit()
func _on_button_3_pressed() -> void:
	GameManager.loadData()
