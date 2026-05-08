extends Node2D

func _ready() -> void:
	enemy_type = "zulmani"
	patrol_points = [position + Vector2(100, 0), position - Vector2(100, 0)]
