extends CharacterBody2D

@export var Bullet: PackedScene = preload("res://scenes/player/bullet.tscn")
const SPEED = 600.0

func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("left", "right", "null", "null")
	velocity = direction * SPEED
			
	if Input.is_action_just_pressed("shoot"):
		var bullet = Bullet.instantiate()
		#bullet.position = position
		bullet.global_position = global_position
		get_parent().add_child.call_deferred(bullet)
	
	move_and_slide()
