extends Node

var score: int = 0
var hp: int = 5

func _ready() -> void:
	EventBus.health_edit.connect(edit_health)
	EventBus.enemy_offscreen.connect(enemy_passed)
	EventBus.enemy_dead.connect(enemy_died)

func _process(delta: float) -> void:
	pass
	
func edit_health(by: int) -> void:
	hp += by
	print(hp)
	
func enemy_passed() -> void:
	EventBus.health_edit.emit(-1)
	
func enemy_died() -> void:
	score += 20
	EventBus.points_edit.emit()
