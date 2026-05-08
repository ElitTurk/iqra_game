extends Control

@onready var start_button: Button = $VBoxContainer/StartButton
@onready var load_button: Button = $VBoxContainer/LoadButton
@onready var settings_button: Button = $VBoxContainer/SettingsButton
@onready var exit_button: Button = $VBoxContainer/ExitButton

func _ready() -> void:
	start_button.pressed.connect(_on_start_pressed)
	load_button.pressed.connect(_on_load_pressed)
	settings_button.pressed.connect(_on_settings_pressed)
	exit_button.pressed.connect(_on_exit_pressed)
	
	EventBus.menu_opened.emit("MainMenu")

func _on_start_pressed() -> void:
	EventBus.menu_closed.emit("MainMenu")
	get_tree().change_scene_to_file("res://scenes/main/Main.tscn")

func _on_load_pressed() -> void:
	if SaveSystem.get_save_exists(0):
		var save_data = SaveSystem.load_game(0)
		EventBus.game_loading.emit()
		get_tree().change_scene_to_file("res://scenes/main/Main.tscn")

func _on_settings_pressed() -> void:
	EventBus.hud_notification.emit("Settings not yet implemented", 2.0)

func _on_exit_pressed() -> void:
	get_tree().quit()
