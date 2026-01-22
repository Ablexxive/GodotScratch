extends Control


func _ready() -> void:
	$Label.text = "High Score: %s" % [Global.score]

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (Input.is_action_just_pressed("start_game"))   :
		go_to_game()

func go_to_game() -> void:
	call_deferred("_change_scene")

func _change_scene() -> void:
	get_tree().change_scene_to_file("res://scenes/game.tscn")
