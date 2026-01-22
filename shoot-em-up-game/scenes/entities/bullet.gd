extends Area2D

var bullet_offset: float = 16.0
var bullet_speed: float = 450.0
var direction: Vector2

func setup(pos: Vector2, dir: Vector2) -> void:
	position = pos + (dir * bullet_offset)
	direction = dir

func _physics_process(delta: float) -> void:
	position += direction * bullet_speed * delta

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()

func _ready() -> void:
	var tween = get_tree().create_tween()
	tween.tween_property($BulletSprite, "scale", Vector2(1.5, 1.5),0.05).from(Vector2.ZERO)
	$AudioStreamPlayer2D.play()

func _on_body_entered(body: Node2D) -> void:
	if "hit" in body: # check if function exists in body
		body.hit()
	queue_free()
