extends CharacterBody2D
@onready var animation=$AnimationSprite2D
@onready var collision =$CollisionPolygon2D
@onready var label=$text/Label
const jumpspeed=-350
var end=false
const SPEED=450
const gravity=980
const dash=2000
const cooldown=5
var timer=0
var pos=Vector2(0,0)
const DASH_DURATION = 0.2
var dash_duration_timer=0
var dashControl=false
var direction=0
var previousanim=""
var collision_polygons={
	"idle": PackedVector2Array([
		Vector2(76, 73), Vector2(50, 103),
		Vector2(27, 210), Vector2(34, 362),
		Vector2(27, 432), Vector2(49, 434),
		Vector2(71, 311), Vector2(73, 429),
		Vector2(100, 434), Vector2(119, 428),
		Vector2(97, 400), Vector2(98, 286),
		Vector2(93, 170), Vector2(102, 108)
	]),
	"run": PackedVector2Array([
		Vector2(117, 85), Vector2(81, 98),
		Vector2(50, 144), Vector2(22, 194),
		Vector2(9, 269), Vector2(12, 357),
		Vector2(12, 388), Vector2(71, 311),
		Vector2(50, 415), Vector2(81, 434),
		Vector2(119, 428), Vector2(97, 400),
		Vector2(127, 290), Vector2(117, 207),
		Vector2(132, 122)
	]),
	"jump": PackedVector2Array([
		Vector2(151, 83), Vector2(81, 98),
		Vector2(50, 144), Vector2(-17, 185),
		Vector2(3, 242), Vector2(-12, 337),
		Vector2(17, 402), Vector2(71, 311),
		Vector2(24, 412), Vector2(69, 418),
		Vector2(85, 416), Vector2(97, 400),
		Vector2(127, 290), Vector2(147, 202),
		Vector2(154, 119)
	]),
	"dash": PackedVector2Array([
		Vector2(167, 69), Vector2(139, 72),
		Vector2(81, 98), Vector2(22, 125),
		Vector2(-17, 185), Vector2(3, 242),
		Vector2(-32, 387), Vector2(-2, 421),
		Vector2(20, 419), Vector2(18, 373),
		Vector2(71, 311), Vector2(78, 353),
		Vector2(73, 387), Vector2(101, 402),
		Vector2(124, 401), Vector2(124, 312),
		Vector2(149, 290), Vector2(170, 236),
		Vector2(194, 180), Vector2(190, 111),
		Vector2(182, 85)
	]),
	"reverse":PackedVector2Array([
		Vector2(78.0, 145.0),Vector2(56.0, 86.0),
		Vector2(20.0, 94.0),Vector2(22.0, 125.0),
		Vector2(31.0, 162.0),Vector2(39.0, 203.0),
		Vector2(19.0, 240.0),Vector2(51.0, 248.0),
		Vector2(21.0, 284.0),Vector2(33.0, 321.0),
		Vector2(48.055, 429.0),Vector2(71.0, 433.0),
		Vector2(102.0, 420.0),Vector2(79.0, 343.0),
		Vector2(106.0, 345.0),Vector2(131.0, 390.0),
		Vector2(133.0, 325.0),Vector2(79.0, 303.0),
		Vector2(133.0, 276.0),Vector2(141.0, 257.0),
		Vector2(137.0, 225.0),Vector2(124.0, 194.0),
		Vector2(106.0, 162.0)
	]),
	"revJump":PackedVector2Array([
		Vector2(78.0, 126.0),Vector2(30.0, 81.0),
		Vector2(-8.0, 87.0),
		Vector2(-1.0, 135.0),Vector2(31.0, 162.0),
		Vector2(39.0, 203.0),Vector2(19.0, 240.0),
		Vector2(51.0, 248.0),Vector2(21.0, 284.0),
		Vector2(33.0, 321.0),Vector2(61.0, 373.0),
		Vector2(65.0, 411.0),Vector2(86.0, 415.0),
		Vector2(117.0, 405.0),Vector2(79.0, 343.0),
		Vector2(106.0, 345.0),Vector2(137.0, 393.0),
		Vector2(149.0, 331.0),Vector2(79.0, 303.0),
		Vector2(102.0, 275.0),Vector2(119.0, 247.0),
		Vector2(109.0, 217.0),Vector2(97.0, 173.0),
		Vector2(161.0, 185.0),
	])
}
func _process(delta: float) -> void:
	if end:
		get_tree().paused=true
		animation.play("idle")
		if Input.is_action_just_pressed("next"):
			get_tree().paused=false
			get_tree().change_scene_to_file("res://level1.tscn")
			end=false
	
func _physics_process(delta):
	if get_tree().paused:
		return
	if dash_duration_timer>0:
		dash_duration_timer-=delta
	if timer>0:
		timer=timer-delta
	if Input.is_action_just_pressed("restart"):
		get_tree().reload_current_scene()
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y=jumpspeed
	if Input.is_action_pressed("right"):
		direction=1
	elif Input.is_action_pressed("left"):
		direction=-1
	else:
		direction=0
	if dash_duration_timer>0:
		velocity.x=dash
	else:
		velocity.x=direction*SPEED
	if not is_on_floor():
		velocity.y=velocity.y+(gravity*delta)
	if Input.is_action_just_pressed("dash") and timer<=0:
		dash_duration_timer=DASH_DURATION
		dashControl=true
		timer=cooldown
	move_and_slide()
	if not is_on_floor():
		if animation.animation!="jump":
			if direction==-1:
				animation.play("revJump")
			else:
				animation.play("jump")
	elif direction!=0:
		if animation.animation!="run":
			if direction==1:
				animation.play("run")
			else:
				animation.play("reverse")
	else:
		if animation.animation!="idle":
			animation.play("idle")
	if dashControl:
		if animation.animation!="dash":
			animation.play("dash")
			dashControl=false
	update_collision()
func update_collision():
	collision.polygon = collision_polygons[animation.animation]
func _ready():
	pos=global_position
func _on_spike_1_body_entered(body:CharacterBody2D) -> void:
	body.global_position=pos
func _on_area_2d_body_entered(body:CharacterBody2D) -> void:
	body.global_position=pos
func _on_spike_3_body_entered(body:CharacterBody2D) -> void:
	body.global_position=pos
func _on_finishportal_body_entered(body:CharacterBody2D) -> void:
	get_tree().paused=true
	label.visible=true
	label.text="LEVEL COMPLETED press ENTER for next level"
	label.position=Vector2(150,100)
	end=true
func _on_deathzone_body_entered(body:CharacterBody2D) -> void:
	body.global_position=pos
