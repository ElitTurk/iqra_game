extends Node2D

func _ready() -> void:
	enemy_type = "waswas"
	patrol_points = [position + Vector2(50, 0), position - Vector2(50, 0)]
