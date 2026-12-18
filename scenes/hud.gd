extends Control

func _ready() -> void:
	EventBus.points_edit.connect(score_edited)
	EventBus.health_edit.connect(health_edited)

func _process(delta: float) -> void:
	pass

func score_edited() -> void:
	%ScoreLabel.text = str(GameManager.score)
	
func health_edited(by: int) -> void:
	%HealthLabel.text = "*".repeat(GameManager.hp)
