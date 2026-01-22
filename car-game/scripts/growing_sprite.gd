extends Sprite2D
class_name GrowingSprite2D

var scale_growth: float = 1.000000001
var time: float = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _physics_process(delta: float) -> void:
	time += delta
	if (time>1.0):
		time = 0.0
		scale += scale * scale_growth
