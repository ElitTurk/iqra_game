extends HBoxContainer

@onready var hp_label: Label = $VBoxContainer/HPContainer/HPLabel
@onready var hp_bar: ProgressBar = $VBoxContainer/HPContainer/HPBar
@onready var mana_label: Label = $VBoxContainer/ManaContainer/ManaLabel
@onready var mana_bar: ProgressBar = $VBoxContainer/ManaContainer/ManaBar
@onready var level_label: Label = $VBoxContainer/LevelLabel
@onready var notification_label: Label = $NotificationContainer/NotificationLabel
@onready var notification_timer: Timer = $NotificationContainer/NotificationTimer

var player: Node = null

func _ready() -> void:
	player = get_tree().root.find_child("Player", true, false)
	
	if player:
		EventBus.player_health_changed.connect(_on_player_health_changed)
		EventBus.player_mana_changed.connect(_on_player_mana_changed)
		EventBus.player_leveled_up.connect(_on_player_leveled_up)
		EventBus.hud_notification.connect(_on_notification)
		
		_on_player_health_changed(player.current_hp, player.max_hp)
		_on_player_mana_changed(player.current_mana, player.max_mana)

func _on_player_health_changed(current: int, max_value: int) -> void:
	hp_label.text = "%d / %d" % [current, max_value]
	hp_bar.max_value = max_value
	hp_bar.value = current
	
	var health_percentage = float(current) / float(max_value)
	if health_percentage > 0.5:
		hp_bar.modulate = Color.GREEN
	elif health_percentage > 0.25:
		hp_bar.modulate = Color.YELLOW
	else:
		hp_bar.modulate = Color.RED

func _on_player_mana_changed(current: int, max_value: int) -> void:
	mana_label.text = "%d / %d" % [current, max_value]
	mana_bar.max_value = max_value
	mana_bar.value = current
	mana_bar.modulate = Color.CYAN

func _on_player_leveled_up(new_level: int) -> void:
	level_label.text = "Level: %d" % new_level
	show_notification("LEVEL UP!", 2.0)

func _on_notification(message: String, duration: float) -> void:
	show_notification(message, duration)

func show_notification(message: String, duration: float) -> void:
	notification_label.text = message
	notification_label.visible = true
	notification_timer.wait_time = duration
	notification_timer.start()
	await notification_timer.timeout
	notification_label.visible = false
