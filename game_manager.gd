extends Node

var score: int = 0
var hp: int = 5

func _ready() -> void:
	EventBus.health_edit.connect(_edit_health)

func _process(delta: float) -> void:
	pass
	
func _edit_health(by: int) -> void:
	hp += by
	#print("HP: {}", hp)
