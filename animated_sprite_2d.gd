extends AnimatedSprite2D
@onready var animated_sprite = $AnimatedSprite2D
func _ready() -> void:
	animated_sprite.play("idle")
func _process(delta: float) -> void:
	pass
