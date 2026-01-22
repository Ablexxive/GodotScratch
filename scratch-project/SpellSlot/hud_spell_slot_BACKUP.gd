#extends TextureButton
extends Button

@onready var cooldown_bar = $CooldownBar
@onready var key = $Key
@onready var time = $Time
@onready var timer = $Timer

var change_key: String = ""
	#set(value):
		#change_key = value
		#key.text = value
#
		#shortcut = Shortcut.new()
		#var input_key = InputEventKey.new()
		#input_key.keycode = value.unicode_at(0)
#
		#shortcut.events = [input_key]
#

func _ready() -> void:
	change_key = "1"
	set_key(change_key)
	cooldown_bar.max_value = timer.wait_time
	cooldown_bar.value = 0
	set_process(false)

	self.pressed.connect(_on_pressed)
	timer.timeout.connect(_on_timer_timeout)

func set_key(in_key: String) -> void:
	key.text = in_key

	# TODO: Pipe in our actual keybindings and not this input key event
	shortcut = Shortcut.new()
	var input_key = InputEventKey.new()
	input_key.keycode = in_key.unicode_at(0)

	shortcut.events = [input_key]

func _process(_delta:float) ->void:
	time.text = "%3.1f" % timer.time_left
	cooldown_bar.value = timer.time_left
	print("CD - value: %3.1f - %3.1f" % [timer.time_left, cooldown_bar.value])

func _on_pressed() -> void:
	timer.start()
	disabled = true
	set_process(true)

func _on_timer_timeout() -> void:
	disabled = false
	time.text = ""
	cooldown_bar.value = 0
	set_process(false)
