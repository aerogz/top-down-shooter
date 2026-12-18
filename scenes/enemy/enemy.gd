extends Area2D

const SPEED: int = 200

func _ready() -> void:
	pass 

func _physics_process(delta: float) -> void:
	position += transform.y * SPEED * delta
	if position.y >= 384.0:
		EventBus.enemy_offscreen.emit()
		queue_free()
