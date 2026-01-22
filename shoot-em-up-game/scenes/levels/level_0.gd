extends Node2D

var bullet_scene: PackedScene = preload("res://scenes/entities/bullet.tscn")
const BULLET_SPEED: float = 200.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# change to Input.MOUSE_MODE_CONFINED_HIDDEN to lock mouse to game for "shipping"
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	print(get_tree().get_nodes_in_group("Drones"))

	var light_tween = create_tween()
	light_tween.set_loops()
	light_tween.tween_property($TilemapLayers/FGLayer/SignLight, "energy", 3.2, 1)
	light_tween.tween_property($TilemapLayers/FGLayer/SignLight, "energy", 0.7, 1)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_player_shoot(pos: Vector2, dir: Vector2) -> void:
	var bullet = bullet_scene.instantiate() as Area2D
	bullet.setup(pos, dir)
	bullet.connect("body_entered", bullet_hit)
	$Bullets.add_child(bullet)

func bullet_hit(body: Node2D) -> void:
	#print("Bullet hit: %s" % [body])
	pass
