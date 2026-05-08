extends Node2D
class_name NurSanctuary

func _ready() -> void:
	var map_node = MapBase.new()
	map_node.map_name = "Nur Sanctuary"
	map_node.enemy_spawn_points = [
		Vector2(200, 200),
		Vector2(500, 150),
		Vector2(800, 300),
		Vector2(300, 500),
		Vector2(900, 500)
	]
	map_node.spawn_enemy_count = 3
	add_child(map_node)
