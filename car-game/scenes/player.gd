class_name Player
extends CharacterBody2D

var direction: Vector2 = Vector2(1.0, 1.0)
var speed: int = 80


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# := - strict typing, var has to be that type going forward
func _check_input() -> void:
	var inputVector := Input.get_vector("left", "right", "up", "down")

	direction = inputVector.normalized()
	animation()

	if direction:
		velocity = direction * speed
	else:
		velocity = velocity.move_toward(Vector2.ZERO, speed)

	move_and_slide()

func animation():
	if direction:
		if direction.y == 0:
			$AnimatedSprite2D.play("left_walk")
			$AnimatedSprite2D.flip_h = direction.x > 0
		else:
			if direction.y > 0:
				$AnimatedSprite2D.play("down_walk")
			else:
				$AnimatedSprite2D.play("up_walk")

	else:
		$AnimatedSprite2D.frame = 0

func _physics_process(_delta: float) -> void:
	_check_input()
