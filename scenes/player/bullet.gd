extends Area2D

const SPEED: int = 1000
const DAMAGE: int = 10

func _ready() -> void:
	pass # Replace with function body.

func _physics_process(delta: float) -> void:
	position -= transform.y * SPEED * delta
	if position.y <= -380.0:
		queue_free()
	
