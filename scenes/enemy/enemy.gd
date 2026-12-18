extends Area2D

@export var health: int = 20
const SPEED: int = 200

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	position += transform.y * SPEED * delta
	if position.y >= 384.0:
		EventBus.enemy_offscreen.emit()
		queue_free()
		
func take_damage(damage: int) -> void:
	health -= damage
	if health <= 0:
		EventBus.enemy_dead.emit()
		queue_free()
