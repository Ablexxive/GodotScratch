extends Node


func player_death() -> void:
	call_deferred("_change_scene")

func _change_scene() -> void:
	get_tree().change_scene_to_file("res://scenes/levels/level_0.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
