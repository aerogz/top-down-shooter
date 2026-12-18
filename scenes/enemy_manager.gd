extends Node2D

@export var Enemy: PackedScene = preload("res://scenes/enemy/enemy.tscn")

const Y: int = -320
@onready var timer: Timer = %Timer

func _ready() -> void:
	timer.start()
	
func _process(delta: float) -> void:
	pass

func _on_timer_timeout() -> void:
	var x: float = randf_range(-576, 576)
	var enemy = Enemy.instantiate()
	enemy.global_position = Vector2(x, Y)
	get_parent().add_child.call_deferred(enemy)
	
