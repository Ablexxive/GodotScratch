extends StaticBody2D

@export var box_sprites: Array[Texture] = []
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Sprite2D.texture = box_sprites.pick_random()
