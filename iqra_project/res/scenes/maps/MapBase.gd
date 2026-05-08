extends Node2D

@export var map_name: String = ""
@export var enemy_spawn_points: Array[Vector2] = []
@export var spawn_enemy_count: int = 5

func _ready() -> void:
	EventBus.map_changed.emit(map_name)
	_spawn_enemies()

func _spawn_enemies() -> void:
	if enemy_spawn_points.is_empty():
		return
	
	for i in range(spawn_enemy_count):
		var spawn_point = enemy_spawn_points[i % enemy_spawn_points.size()]
		_spawn_enemy_at(spawn_point, ["zulmani", "waswas"].pick_random())

func _spawn_enemy_at(position: Vector2, enemy_type: String) -> void:
	var enemy_scene = preload("res://scenes/enemies/EnemyBase.tscn")
	var enemy = enemy_scene.instantiate()
	enemy.position = position
	enemy.enemy_type = enemy_type
	add_child(enemy)
