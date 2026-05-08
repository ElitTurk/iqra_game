extends Node

const SAVE_PATH: String = "user://saves/"
const SAVE_FILE_EXTENSION: String = ".json"

func _ready() -> void:
	var dir = DirAccess.open(SAVE_PATH)
	if dir == null:
		DirAccess.make_absolute(ProjectSettings.globalize_path(SAVE_PATH))
	EventBus.game_saved.connect(_on_game_saved)

func save_game(slot: int, game_data: Dictionary) -> bool:
	var file_path: String = SAVE_PATH + "iqra_save_{slot}.json".format({"slot": slot})
	var json_string: String = JSON.stringify(game_data)
	
	var file = FileAccess.open(file_path, FileAccess.WRITE)
	if file == null:
		push_error("SaveSystem: Could not open file for writing: ", file_path)
		return false
	
	file.store_string(json_string)
	return true

func load_game(slot: int) -> Dictionary:
	var file_path: String = SAVE_PATH + "iqra_save_{slot}.json".format({"slot": slot})
	
	if not FileAccess.file_exists(file_path):
		push_error("SaveSystem: Save file not found: ", file_path)
		return {}
	
	var file = FileAccess.open(file_path, FileAccess.READ)
	if file == null:
		push_error("SaveSystem: Could not open file for reading: ", file_path)
		return {}
	
	var json_string: String = file.get_as_text()
	var json = JSON.new()
	var error = json.parse(json_string)
	
	if error != OK:
		push_error("SaveSystem: JSON parse error: ", error)
		return {}
	
	return json.data if json.data else {}

func get_save_exists(slot: int) -> bool:
	var file_path: String = SAVE_PATH + "iqra_save_{slot}.json".format({"slot": slot})
	return FileAccess.file_exists(file_path)

func delete_save(slot: int) -> bool:
	var file_path: String = SAVE_PATH + "iqra_save_{slot}.json".format({"slot": slot})
	
	if FileAccess.file_exists(file_path):
		var error = DirAccess.remove_absolute(file_path)
		return error == OK
	
	return false

func _on_game_saved() -> void:
	pass
