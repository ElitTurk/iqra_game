extends Node

var enemy: EnemyBase = null
var player: Node = null
var state_timer: float = 0.0
var attack_cooldown: float = 0.0

func _ready() -> void:
	player = get_tree().root.find_child("Player", true, false)

func set_enemy_base(enemy_base: EnemyBase) -> void:
	enemy = enemy_base

func update_state(delta: float) -> void:
	if enemy == null or player == null:
		return
	
	state_timer += delta
	attack_cooldown = max(0, attack_cooldown - delta)
	
	match enemy.current_state:
		"idle":
			_update_idle_state(delta)
		"patrol":
			_update_patrol_state(delta)
		"chase":
			_update_chase_state(delta)
		"attack":
			_update_attack_state(delta)
		"flee":
			_update_flee_state(delta)

func _update_idle_state(delta: float) -> void:
	var distance_to_player = enemy.position.distance_to(player.position)
	
	if distance_to_player < BalanceConfig.ENEMY_CHASE_RANGE:
		enemy.change_state("chase")
	elif state_timer > BalanceConfig.ZULMANI_PATROL_WAIT_TIME:
		enemy.change_state("patrol")
		state_timer = 0.0

func _update_patrol_state(delta: float) -> void:
	var distance_to_player = enemy.position.distance_to(player.position)
	
	if distance_to_player < BalanceConfig.ENEMY_CHASE_RANGE:
		enemy.change_state("chase")
		return
	
	if enemy.patrol_points.is_empty():
		enemy.change_state("idle")
		state_timer = 0.0
		return
	
	var target_point = enemy.patrol_points[enemy.patrol_index]
	var distance_to_target = enemy.position.distance_to(target_point)
	
	if distance_to_target < 10.0:
		enemy.patrol_index = (enemy.patrol_index + 1) % enemy.patrol_points.size()
		if state_timer > BalanceConfig.ZULMANI_PATROL_WAIT_TIME:
			state_timer = 0.0
	else:
		enemy.move_towards(target_point, BalanceConfig.ENEMY_PATROL_SPEED, delta)

func _update_chase_state(delta: float) -> void:
	var distance_to_player = enemy.position.distance_to(player.position)
	
	if distance_to_player > BalanceConfig.ENEMY_CHASE_RANGE:
		enemy.change_state("patrol")
		state_timer = 0.0
		return
	
	if distance_to_player < BalanceConfig.ENEMY_ATTACK_RANGE:
		enemy.change_state("attack")
		return
	
	enemy.move_towards(player.position, BalanceConfig.ENEMY_CHASE_SPEED, delta)

func _update_attack_state(_delta: float) -> void:
	var distance_to_player = enemy.position.distance_to(player.position)
	
	if distance_to_player > BalanceConfig.ENEMY_ATTACK_RANGE:
		enemy.change_state("chase")
		return
	
	if attack_cooldown <= 0:
		_perform_attack()
		attack_cooldown = 1.5

func _update_flee_state(delta: float) -> void:
	var direction_away = (enemy.position - player.position).normalized()
	enemy.position += direction_away * BalanceConfig.ENEMY_FLEE_SPEED * delta

func _perform_attack() -> void:
	var damage = enemy.stats.get("attack", 6)
	if randf() < BalanceConfig.CRITICAL_CHANCE:
		damage = int(damage * BalanceConfig.CRITICAL_MULTIPLIER)
	
	EventBus.damage_dealt.emit(enemy, player, damage, randf() < BalanceConfig.CRITICAL_CHANCE)
