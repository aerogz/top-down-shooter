extends Control

func _ready() -> void:
	EventBus.points_edit.connect(score_edited)
	EventBus.health_edit.connect(health_edited)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func score_edited() -> void:
	%ScoreLable.text = str(GameManager.score)
	
func health_edited(by: int) -> void:
	%HealthLable.text = "*".repeat(GameManager.hp)
