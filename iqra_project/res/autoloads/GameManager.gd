extends Node

var current_map: String = "NurSanctuary"
var player_node: Node = null
var game_paused: bool = false
var game_running: bool = false

func _ready() -> void:
	EventBus.game_started.connect(_on_game_started)
	EventBus.game_paused.connect(_on_game_paused)
	EventBus.game_resumed.connect(_on_game_resumed)
	EventBus.player_spawned.connect(_on_player_spawned)
	EventBus.player_died.connect(_on_player_died)

func _process(_delta: float) -> void:
	if game_paused:
		get_tree().paused = true
	else:
		get_tree().paused = false

func start_game() -> void:
	game_running = true
	EventBus.game_started.emit()

func pause_game() -> void:
	if not game_paused:
		game_paused = true
		EventBus.game_paused.emit()

func resume_game() -> void:
	if game_paused:
		game_paused = false
		EventBus.game_resumed.emit()

func load_map(map_name: String) -> void:
	current_map = map_name
	EventBus.map_changed.emit(map_name)

func _on_game_started() -> void:
	pass

func _on_game_paused() -> void:
	pass

func _on_game_resumed() -> void:
	pass

func _on_player_spawned(player: Node) -> void:
	player_node = player

func _on_player_died() -> void:
	game_running = false
	await get_tree().create_timer(2.0).timeout
