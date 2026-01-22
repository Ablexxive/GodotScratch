extends CharacterBody2D


var speed = 120.0
const JUMP_VELOCITY = -400.0

var hp: int = 3

var move_direction: Vector2 = Vector2.ZERO
var follow_player = false
var player_body: Node2D

var tween: Tween

var already_exploding: bool = false

#Drone Hover Properties
@export var hover_height: float = 12.0
#@export var transition_type: TransitionType = Tween.TRANS_SIN

func _physics_process(delta: float) -> void:
	if follow_player && is_instance_valid(player_body):
		move_direction = (player_body.position-position).normalized()
		velocity = move_direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

	move_and_slide()

func _ready() -> void:
	$Sprite.play("default")
	#probably a cleaner way to loop this?
	tween = get_tree().create_tween().set_loops()
	tween.tween_property($".", "position", Vector2.UP*20,1.0).as_relative()
	tween.set_trans(tween.TRANS_SINE).set_ease(tween.EASE_OUT)
	tween.tween_property($".", "position", Vector2.DOWN*20,1.0).as_relative()
	tween.set_trans(tween.TRANS_SINE).set_ease(tween.EASE_OUT)

func _on_aggro_range_body_entered(body: Node2D) -> void:
	follow_player = true
	$EyeAnimation.play("eye_blink_aggro")
	player_body = body
	tween.stop()
	$AggroLossTimer.stop()

func _on_aggro_range_body_exited(body: Node2D) -> void:
	$AggroLossTimer.start()

func _on_aggro_loss_timer_timeout() -> void:
	follow_player = false
	$EyeAnimation.play("eye_blink_aggro")
	tween.play()

func _on_explosion_range_body_entered(body: Node2D) -> void:
	if "hit" in body:
		body.hit()
	_explode()

#func _on_sprite_animation_finished() -> void:
#dqueue_free()

func hit() -> void:
	var tween = create_tween()
	tween.tween_property($Sprite.material, 'shader_parameter/ShaderProgress', 1.0, 0.1)
	tween.tween_property($Sprite.material, 'shader_parameter/ShaderProgress', 0.0, 0.1)

	#$Sprite.material.set_shader_parameter("ShaderProgress", 0.0)

	hp -=1
	print("hit! HP: %s" % [hp])
	if (hp <= 0):
		_explode()

func _explode() -> void:
	tween.stop()
	speed = 0
	$AudioStreamPlayer2D.play()
	$Sprite.play("explode")
	await $Sprite.animation_finished
	for drone in (get_tree().get_nodes_in_group("Drones")):
		if drone == self:
			continue
		if (position.distance_to(drone.position) < $ExplosionRange/CollisionShape2D.shape.radius):
			drone._explode()
	queue_free()
