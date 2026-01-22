extends Node2D

class_name ScaleGrowth
var direction: Vector2 = Vector2(1.0, 1.0)
var speed: float = 2.5
var scale_growth: float = 1.000000001
var time: float = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _physics_process(delta: float) -> void:
	time += delta
	print(time)
	print(delta)

	if (time > 1.0):
		scale += scale * scale_growth
		time = 0.0
	position += direction * speed
	if (position.x>=100):
		position = Vector2.ZERO
