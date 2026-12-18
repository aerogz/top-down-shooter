extends CharacterBody2D

@export var Bullet: PackedScene = preload("res://scenes/player/bullet.tscn")
@export var fire_rate: float = 0.05
var shooter_timer: float = 0.0
const SPEED = 600.0

func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("left", "right", "null", "null")
	velocity = direction * SPEED
	
	if shooter_timer > 0.0:
		shooter_timer -= delta
	
	if Input.is_action_pressed("shoot") and shooter_timer <= 0.0:
		var bullet = Bullet.instantiate()
		#bullet.position = position
		bullet.global_position = global_position
		get_parent().add_child.call_deferred(bullet)
		shooter_timer = fire_rate
	
	move_and_slide()
