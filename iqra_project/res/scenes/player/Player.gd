extends Node2D

@export var player_speed: float = BalanceConfig.PLAYER_MOVE_SPEED
@export var dash_speed: float = BalanceConfig.PLAYER_DASH_SPEED
@export var dash_cooldown: float = BalanceConfig.PLAYER_DASH_COOLDOWN
@export var dash_duration: float = BalanceConfig.PLAYER_DASH_DURATION

var max_hp: int = BalanceConfig.PLAYER_BASE_HP
var current_hp: int = BalanceConfig.PLAYER_BASE_HP
var max_mana: int = BalanceConfig.PLAYER_BASE_MANA
var current_mana: int = BalanceConfig.PLAYER_BASE_MANA
var level: int = 1
var experience: int = 0
var experience_to_next_level: int = 100
var gold: int = 0

var velocity: Vector2 = Vector2.ZERO
var input_vector: Vector2 = Vector2.ZERO
var is_dashing: bool = false
var dash_available: bool = true
var is_alive: bool = true
var is_animating: bool = false

@onready var sprite: Sprite2D = $Sprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var hitbox: Area2D = $Hitbox
@onready var skill_handler: Node = $PlayerSkillHandler
@onready var animation_controller: Node = $PlayerAnimationController
@onready var collision: CollisionShape2D = $CollisionShape2D

func _ready() -> void:
	EventBus.damage_dealt.connect(_on_damage_received)
	EventBus.player_spawned.emit(self)
	_setup_initial_stats()
	_start_mana_regen()

func _process(delta: float) -> void:
	if not is_alive:
		return
	
	_handle_input()
	_update_movement(delta)
	_clamp_position()

func _handle_input() -> void:
	input_vector = Vector2.ZERO
	if Input.is_action_pressed("ui_right"):
		input_vector.x += 1
	if Input.is_action_pressed("ui_left"):
		input_vector.x -= 1
	if Input.is_action_pressed("ui_down"):
		input_vector.y += 1
	if Input.is_action_pressed("ui_up"):
		input_vector.y -= 1
	
	input_vector = input_vector.normalized()
	
	if Input.is_action_just_pressed("ui_select") and dash_available and not is_dashing:
		_start_dash()

func _update_movement(delta: float) -> void:
	var current_speed = dash_speed if is_dashing else player_speed
	velocity = input_vector * current_speed
	position += velocity * delta
	
	if input_vector != Vector2.ZERO:
		animation_controller.update_animation("move", input_vector)

func _clamp_position() -> void:
	position = position.clamp(Vector2.ZERO, Vector2(1280, 720))

func _start_dash() -> void:
	is_dashing = true
	dash_available = false
	await get_tree().create_timer(dash_duration).timeout
	is_dashing = false
	await get_tree().create_timer(dash_cooldown).timeout
	dash_available = true

func take_damage(amount: int) -> void:
	current_hp = max(0, current_hp - amount)
	EventBus.player_health_changed.emit(current_hp, max_hp)
	
	if current_hp <= 0:
		_die()

func heal(amount: int) -> void:
	current_hp = min(max_hp, current_hp + amount)
	EventBus.player_health_changed.emit(current_hp, max_hp)
	EventBus.healing_applied.emit(self, amount)

func consume_mana(amount: int) -> bool:
	if current_mana >= amount:
		current_mana -= amount
		EventBus.player_mana_changed.emit(current_mana, max_mana)
		return true
	return false

func regenerate_mana(amount: int) -> void:
	current_mana = min(max_mana, current_mana + amount)
	EventBus.player_mana_changed.emit(current_mana, max_mana)

func gain_experience(amount: int) -> void:
	experience += amount
	EventBus.player_experience_changed.emit(experience, experience_to_next_level)
	
	if experience >= experience_to_next_level:
		_level_up()

func _level_up() -> void:
	level += 1
	experience = 0
	experience_to_next_level = int(experience_to_next_level * 1.1)
	max_hp = int(max_hp * 1.1)
	max_mana = int(max_mana * 1.1)
	current_hp = max_hp
	current_mana = max_mana
	EventBus.player_leveled_up.emit(level)

func _die() -> void:
	is_alive = false
	EventBus.player_died.emit()

func _start_mana_regen() -> void:
	await get_tree().create_timer(BalanceConfig.MANA_REGEN_DELAY).timeout
	while is_alive:
		regenerate_mana(int(BalanceConfig.MANA_REGEN_RATE))
		await get_tree().create_timer(1.0).timeout

func _setup_initial_stats() -> void:
	current_hp = max_hp
	current_mana = max_mana
	EventBus.player_health_changed.emit(current_hp, max_hp)
	EventBus.player_mana_changed.emit(current_mana, max_mana)
	EventBus.player_experience_changed.emit(experience, experience_to_next_level)

func _on_damage_received(attacker: Node, target: Node, amount: int, is_critical: bool) -> void:
	if target == self:
		take_damage(amount)
