extends Node2D

var quest_manager: Node = null
var pause_menu: Control = null

func _ready() -> void:
	quest_manager = QuestManager.new()
	add_child(quest_manager)
	
	var player = preload("res://scenes/player/Player.tscn").instantiate()
	player.position = Vector2(640, 360)
	add_child(player)
	
	var hud = preload("res://scenes/ui/HUD.tscn").instantiate()
	add_child(hud)
	
	pause_menu = preload("res://scenes/ui/PauseMenu.tscn").instantiate()
	add_child(pause_menu)
	
	var map = MapBase.new()
	map.map_name = "NurSanctuary"
	map.enemy_spawn_points = [Vector2(300, 200), Vector2(500, 200), Vector2(800, 400), Vector2(200, 500)]
	map.spawn_enemy_count = 3
	add_child(map)
	
	GameManager.start_game()
	quest_manager.start_quest("defeat_zulmani")
	EventBus.play_music.emit("ambient_sanctuary", 2.0)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		var player = get_tree().root.find_child("Player", true, false)
		if player and player.skill_handler:
			player.skill_handler.execute_skill("light_burst")
