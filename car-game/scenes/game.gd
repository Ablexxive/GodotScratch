extends Node2D

var car_scene: PackedScene = preload("res://scenes/car.tscn")
var score: int = 0
var time_left: float = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	score = $Timers/CountDown.time_left
	$CanvasLayer/Label.text = "Score: %s" % [score]

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	time_left = $Timers/CountDown.time_left

func _on_finish_area_body_entered(body: Node2D) -> void:
	if score > Global.score:
		Global.score = score
	go_to_title(body)

func _on_car_timer_timeout() -> void:
	var car = car_scene.instantiate() as Area2D #the 'as' specifiesw type and allows for code completionn
	var pos_marker = $CarStartPositions.get_children().pick_random()
	car.position = pos_marker.position
	$Objects.add_child(car) #car _on_ready is called when added, so we want to update the position beforee
	car.connect("body_entered", go_to_title) # connect signal

func go_to_title(_body: Node2D) -> void:
	call_deferred("_change_scene")

func _change_scene() -> void:
	get_tree().change_scene_to_file("res://scenes/UI/Title.tscn")

func _on_score_timeout() -> void:
	score -= 1
	$CanvasLayer/Label.text = "Score: %s" % [score]
	#$CanvasLayer/Label.text = "Time Left: %s \n \"Score\": %s" % [int(time_left), score]
	#print(str($CanvasLayer/Label.horizontal_alignment))
	#$CanvasLayer/Label.get_horizonatl
	#get_horizontal_alignment

	#$CanvasLayer/Label.horizontal_alignment.set_horizontal_alignment(1)

func _on_count_down_timeout() -> void:
	call_deferred("_change_scene")
