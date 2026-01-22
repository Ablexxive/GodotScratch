extends Area2D

var direction = Vector2.LEFT
var speed = 150

@export var car_sprites: Array[Texture] = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if position.x <0:
		direction.x = 1
		$Sprite2D.flip_h = true
	$Sprite2D.texture = car_sprites.pick_random()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += direction * speed * delta # speed becomes pixels per second


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free() # destorys current instance of node
