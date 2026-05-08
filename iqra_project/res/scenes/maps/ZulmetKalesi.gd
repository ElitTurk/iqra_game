extends Node2D
class_name ZulmetKalesi

func _ready() -> void:
	var map_node = MapBase.new()
	map_node.map_name = "Zulmet Fortress"
	map_node.enemy_spawn_points = [
		Vector2(200, 100),
		Vector2(600, 150),
		Vector2(900, 200),
		Vector2(150, 450),
		Vector2(700, 500)
	]
	map_node.spawn_enemy_count = 4
	add_child(map_node)
