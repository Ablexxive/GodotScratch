extends CharacterBody2D

#movement - at this Speed/Jump vel - player can get up platfroms w/ 3 tiles between
var direction: float
@export var SPEED = 200.0
@export var JUMP_VELOCITY = -320.0

#combat
signal shoot(pos: Vector2, dir: Vector2)
var hp: int = 3

const torso_anim_directions = {
	Vector2i(1,0): 0,
	Vector2i(1,1): 1,
	Vector2i(0,1): 2,
	Vector2i(-1,1): 3,
	Vector2i(-1,0): 4,
	Vector2i(-1,-1): 5,
	Vector2i(0,-1): 6,
	Vector2i(1,-1): 7,
}

func _get_movement_input() -> void:
	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	direction = Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

func _get_shoot_input(_delta: float) -> void:
	if Input.is_action_pressed("shoot"):
		if $ReloadTimer.time_left <= 0.0:
			$ReloadTimer.start()
			shoot.emit(position, get_local_mouse_position().normalized())
			var tween = get_tree().create_tween()
			tween.tween_property($Crosshair, "scale", Vector2(0.1,0.1),0.2)
			tween.tween_property($Crosshair, "scale", Vector2(0.5,0.5),0.4)

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Update input based velocity
	_get_movement_input()
	_animate()
	_update_crosshair()
	move_and_slide()

	_get_shoot_input(delta)

func _animate() -> void:
	$Legs.flip_h = direction < 0
	#$Torso.flip_h = 0 > get_local_mouse_position().x

	if is_on_floor():
		$AnimationPlayer.current_animation = 'run' if direction else 'idle'
	else:
		$AnimationPlayer.current_animation = 'jump'

	var raw_mouse_dir = get_local_mouse_position().normalized()
	var adjusted_mouse_dir = Vector2i(round(raw_mouse_dir.x), round(raw_mouse_dir.y))
	$Torso.frame = torso_anim_directions[adjusted_mouse_dir]

func _update_crosshair() -> void:
	#$Crosshair.position = get_local_mouse_position().normalized() * 55
	$Crosshair.position = get_local_mouse_position()

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	Global.player_death()
	queue_free()

func hit() -> void:
	hp -=1
	print("Player HP: %s" % [hp])
	if (hp <= 0):
		queue_free() #todo more death? Explosion...
