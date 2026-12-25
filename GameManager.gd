extends Node
var life=3
@onready var label:Label=Text.get_node("Label2")
@onready var label1:Label=Text.get_node("Label")
var path="user://dashbound_save.cfg"
var file=ConfigFile.new()
func _ready() -> void:
	label.text="3"
func _process(delta: float) -> void:
	pass
func died():
	life=life-1
	label.text=str(life)
	return life
func reset():
	label.text="3"
	life=3
func not_show():
	label.visible=false
	label1.visible=false
func show():
	label.visible=true
	label1.visible=true
	return
func write(scene_path:String,checkpoint_position: Vector2):
	file.clear()
	print("data cleared")
	print("saving value")
	print(scene_path,checkpoint_position.x,checkpoint_position.y)
	file.set_value("progress","path",scene_path)
	file.set_value("progress","x_value",checkpoint_position.x)
	file.set_value("progress","y_value",checkpoint_position.y)
	file.set_value("progress","life",life)
	file.save(path)
func loadData():
	file.load(path)
	var scene=file.get_value("progress","path")
	var x=file.get_value("progress","x_value")
	var y=file.get_value("progress","y_value")
	life=file.get_value("progress","life")
	var playerpos=Vector2(x,y)
	get_tree().change_scene_to_file(scene)
	await get_tree().scene_changed
	var player=get_tree().current_scene.get_node("player")
	label.text=str(life)
	player.global_position=playerpos
func initalWrite():
	file.clear()
	print("data cleared")
	print("saving value")
	print("Initial value writtern")
	file.set_value("progress","path","res://level1.tscn")
	file.set_value("progress","x_value",11.0)
	file.set_value("progress","y_value",229.0)
	file.set_value("progress","life",3)
	file.save(path)
	return
func pausemenu():
	get_tree().paused=false
	get_tree().change_scene_to_file("res://main.tscn")
