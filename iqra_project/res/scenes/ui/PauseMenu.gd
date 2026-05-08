extends Control

@onready var resume_button: Button = $VBoxContainer/ResumeButton
@onready var save_button: Button = $VBoxContainer/SaveButton
@onready var settings_button: Button = $VBoxContainer/SettingsButton
@onready var menu_button: Button = $VBoxContainer/MenuButton

func _ready() -> void:
	visible = false
	resume_button.pressed.connect(_on_resume_pressed)
	save_button.pressed.connect(_on_save_pressed)
	settings_button.pressed.connect(_on_settings_pressed)
	menu_button.pressed.connect(_on_menu_pressed)
	
	EventBus.game_paused.connect(_on_game_paused)
	EventBus.game_resumed.connect(_on_game_resumed)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		if visible:
			_on_resume_pressed()
		else:
			_show_pause_menu()

func _show_pause_menu() -> void:
	visible = true
	GameManager.pause_game()
	EventBus.menu_opened.emit("PauseMenu")

func _on_resume_pressed() -> void:
	visible = false
	GameManager.resume_game()
	EventBus.menu_closed.emit("PauseMenu")

func _on_save_pressed() -> void:
	var player = get_tree().root.find_child("Player", true, false)
	if player:
		var save_data = {
			"level": player.level,
			"experience": player.experience,
			"hp": player.current_hp,
			"mana": player.current_mana,
			"position": [player.position.x, player.position.y]
		}
		SaveSystem.save_game(0, save_data)
		EventBus.game_saved.emit()
		EventBus.hud_notification.emit("Game Saved!", 2.0)

func _on_settings_pressed() -> void:
	EventBus.hud_notification.emit("Settings not yet implemented", 2.0)

func _on_menu_pressed() -> void:
	GameManager.resume_game()
	get_tree().change_scene_to_file("res://scenes/ui/MainMenu.tscn")

func _on_game_paused() -> void:
	_show_pause_menu()

func _on_game_resumed() -> void:
	visible = false
