extends CharacterBody2D

const SPEED = 600.0

func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("left", "right", "null", "null")
	velocity = direction * SPEED
	if get_slide_collision_count() > 0:
		if get_last_slide_collision().get_collider().is_in_group("enemy"):
			EventBus.health_edit.emit(-1)
	
	move_and_slide()
