extends Node

@onready var master_bus_index: int = AudioServer.get_bus_index("Master")
@onready var music_bus_index: int = AudioServer.get_bus_index("Music") if AudioServer.get_bus_index("Music") >= 0 else master_bus_index
@onready var sfx_bus_index: int = AudioServer.get_bus_index("SFX") if AudioServer.get_bus_index("SFX") >= 0 else master_bus_index

var current_music: AudioStreamPlayer = null
var sfx_players: Dictionary = {}

func _ready() -> void:
	_setup_audio_buses()
	EventBus.play_sound.connect(_on_play_sound)
	EventBus.play_music.connect(_on_play_music)
	EventBus.stop_music.connect(_on_stop_music)
	EventBus.audio_volume_changed.connect(_on_audio_volume_changed)
	
	set_volume("Master", BalanceConfig.MASTER_VOLUME)
	set_volume("Music", BalanceConfig.MUSIC_VOLUME)
	set_volume("SFX", BalanceConfig.SFX_VOLUME)

func _setup_audio_buses() -> void:
	if AudioServer.get_bus_index("Music") < 0:
		AudioServer.add_bus()
		AudioServer.set_bus_name(AudioServer.bus_count - 1, "Music")
	
	if AudioServer.get_bus_index("SFX") < 0:
		AudioServer.add_bus()
		AudioServer.set_bus_name(AudioServer.bus_count - 1, "SFX")

func play_sound(sfx_id: String, position: Vector2 = Vector2.ZERO) -> void:
	var audio_player = AudioStreamPlayer2D.new()
	add_child(audio_player)
	audio_player.global_position = position
	audio_player.bus = "SFX"
	
	var resource_path: String = "res://assets/audio/sfx/{id}.ogg".format({"id": sfx_id})
	if ResourceLoader.exists(resource_path):
		audio_player.stream = load(resource_path)
		audio_player.play()
		await audio_player.finished
		audio_player.queue_free()
	else:
		push_warning("AudioManager: SFX not found: ", resource_path)
		audio_player.queue_free()

func play_music(track_id: String, fade_in: float = 0.0) -> void:
	if current_music != null:
		if fade_in > 0:
			var tween = create_tween()
			tween.tween_property(current_music, "volume_db", -80.0, fade_in)
			await tween.finished
		current_music.stop()
		current_music.queue_free()
	
	current_music = AudioStreamPlayer.new()
	add_child(current_music)
	current_music.bus = "Music"
	
	var resource_path: String = "res://assets/audio/music/{id}.ogg".format({"id": track_id})
	if ResourceLoader.exists(resource_path):
		current_music.stream = load(resource_path)
		if fade_in > 0:
			current_music.volume_db = -80.0
			current_music.play()
			var tween = create_tween()
			tween.tween_property(current_music, "volume_db", 0.0, fade_in)
		else:
			current_music.play()
	else:
		push_warning("AudioManager: Music not found: ", resource_path)

func stop_music(fade_out: float = 0.0) -> void:
	if current_music != null:
		if fade_out > 0:
			var tween = create_tween()
			tween.tween_property(current_music, "volume_db", -80.0, fade_out)
			await tween.finished
		current_music.stop()
		current_music.queue_free()
		current_music = null

func set_volume(bus_name: String, volume: float) -> void:
	var bus_index: int = AudioServer.get_bus_index(bus_name)
	if bus_index >= 0:
		var db = linear_to_db(volume)
		AudioServer.set_bus_volume_db(bus_index, db)
		EventBus.audio_volume_changed.emit(bus_name, volume)

func _on_play_sound(sfx_id: String, position: Vector2) -> void:
	play_sound(sfx_id, position)

func _on_play_music(track_id: String, fade_in: float) -> void:
	play_music(track_id, fade_in)

func _on_stop_music(fade_out: float) -> void:
	stop_music(fade_out)

func _on_audio_volume_changed(bus: String, volume: float) -> void:
	pass
