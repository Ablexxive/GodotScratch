extends StaticBody2D

@export var tree_sprites: Array[Texture] = []
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Tree1.texture = tree_sprites.pick_random()
