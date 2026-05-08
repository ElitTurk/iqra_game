extends Node2D

@export var enemy_type: String = "zulmani"
@export var patrol_points: Array[Vector2] = []

var stats: Dictionary = {}
var current_hp: int = 0
var max_hp: int = 0
var current_state: String = "idle"
var target: Node = null
var patrol_index: int = 0
var velocity: Vector2 = Vector2.ZERO

@onready var sprite: Sprite2D = $Sprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var collision: CollisionShape2D = $CollisionShape2D
@onready var ai: Node = $EnemyAI

func _ready() -> void:
	_load_stats()
	current_hp = max_hp
	add_to_group("enemy")
	EventBus.enemy_spawned.emit(self)
	EventBus.damage_dealt.connect(_on_damage_received)
	ai.set_enemy_base(self)

func _load_stats() -> void:
	stats = BalanceConfig.get_enemy_stats(enemy_type)
	max_hp = stats.get("hp", 30)
	current_hp = max_hp

func _process(delta: float) -> void:
	if current_hp <= 0:
		return
	
	ai.update_state(delta)
	_update_animation()

func take_damage(amount: int, attacker: Node) -> void:
	current_hp = max(0, current_hp - amount)
	EventBus.enemy_health_changed.emit(self, current_hp, max_hp)
	
	if current_hp <= 0:
		_die(attacker)
	else:
		_check_flee_condition()

func _check_flee_condition() -> void:
	var hp_percentage = float(current_hp) / float(max_hp)
	if hp_percentage <= BalanceConfig.ENEMY_FLEE_HP_THRESHOLD:
		change_state("flee")

func change_state(new_state: String) -> void:
	if current_state != new_state:
		current_state = new_state
		EventBus.enemy_state_changed.emit(self, new_state)

func move_towards(target_pos: Vector2, speed: float, delta: float) -> void:
	var direction = (target_pos - position).normalized()
	position += direction * speed * delta

func _die(attacker: Node) -> void:
	EventBus.enemy_died.emit(self, stats.get("exp_reward", 0))
	if attacker == get_tree().get_root().find_child("Player", true, false):
		attacker.gain_experience(stats.get("exp_reward", 0))
	queue_free()

func _update_animation() -> void:
	match current_state:
		"idle":
			if animation_player.has_animation("idle"):
				animation_player.play("idle")
		"patrol":
			if animation_player.has_animation("walk"):
				animation_player.play("walk")
		"chase":
			if animation_player.has_animation("walk"):
				animation_player.play("walk")
		"attack":
			if animation_player.has_animation("attack"):
				animation_player.play("attack")
		"flee":
			if animation_player.has_animation("walk"):
				animation_player.play("walk")

func _on_damage_received(attacker: Node, target: Node, amount: int, _is_critical: bool) -> void:
	if target == self:
		take_damage(amount, attacker)
