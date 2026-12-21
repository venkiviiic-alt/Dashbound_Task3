extends AnimatableBody2D
var startpos:Vector2
var endpos:Vector2
var targetpos:Vector2
var speed=120
var travel_distance = Vector2(0, -300)
func _ready() -> void:
	startpos=global_position
	endpos=startpos+travel_distance
	targetpos=endpos
func _physics_process(delta: float) -> void:
	global_position=global_position.move_toward(targetpos,speed*delta)
	if global_position.distance_to(targetpos)<1.0:
		if targetpos==endpos:
			targetpos=startpos
		else:
			targetpos=endpos
