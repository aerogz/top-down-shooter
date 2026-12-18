extends Area2D

const SPEED: int = 1000
const DAMAGE: int = 10

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	position -= transform.y * SPEED * delta
	if position.y <= -380.0:
		queue_free()
	
func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemy"):
		EventBus.bullet_hit_enemy.emit(area, DAMAGE)
