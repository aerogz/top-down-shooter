extends Node

signal health_edit(by: int)

signal enemy_dead(object: Object)
signal enemy_offscreen()
signal bullet_hit_enemy(enemy: Area2D, damage: int)

signal points_edit(by: int)
