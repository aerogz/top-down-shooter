extends Node

var score: int = 0
var hp: int = 5

func _ready() -> void:
	EventBus.health_edit.connect(edit_health)
	EventBus.enemy_offscreen.connect(enemy_passed)
	EventBus.enemy_dead.connect(enemy_died)
	EventBus.game_over.connect(game_over)
	EventBus.restart.connect(restart)

func _process(delta: float) -> void:
	pass
	
func edit_health(by: int) -> void:
	hp += by
	if hp <= 0:
		EventBus.game_over.emit()
	
func enemy_passed() -> void:
	EventBus.health_edit.emit(-1)
	
func enemy_died() -> void:
	score += 20
	EventBus.points_edit.emit()
	
func game_over() -> void:
	get_tree().change_scene_to_file("res://scenes/game_over.tscn")
	
func restart() -> void:
	score = 0
	hp = 5
