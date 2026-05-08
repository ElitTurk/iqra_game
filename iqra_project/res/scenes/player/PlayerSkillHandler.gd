extends Node

var skill_cooldowns: Dictionary = {}
var skills: Array[SkillData] = []

@onready var player: Node2D = get_parent()

func _ready() -> void:
	_initialize_skills()

func _initialize_skills() -> void:
	# Placeholder: Load skills from resources
	var light_burst = SkillData.new("light_burst", "طاقة النور", BalanceConfig.LIGHT_BURST_MANA_COST, BalanceConfig.LIGHT_BURST_COOLDOWN, BalanceConfig.LIGHT_BURST_DAMAGE)
	var holy_shield = SkillData.new("holy_shield", "درع مقدس", BalanceConfig.HOLY_SHIELD_MANA_COST, BalanceConfig.HOLY_SHIELD_COOLDOWN, 0)
	var divine_wave = SkillData.new("divine_wave", "موجة إلهية", BalanceConfig.DIVINE_WAVE_MANA_COST, BalanceConfig.DIVINE_WAVE_COOLDOWN, BalanceConfig.DIVINE_WAVE_DAMAGE)
	
	skills = [light_burst, holy_shield, divine_wave]

func execute_skill(skill_id: String) -> bool:
	var skill = _find_skill(skill_id)
	if skill == null:
		return false
	
	if not player.consume_mana(skill.mana_cost):
		return false
	
	if is_skill_on_cooldown(skill_id):
		return false
	
	_trigger_skill(skill)
	_start_cooldown(skill_id, skill.cooldown)
	return true

func _trigger_skill(skill: SkillData) -> void:
	EventBus.skill_executed.emit(skill.skill_id, player)
	
	match skill.skill_id:
		"light_burst":
			_execute_light_burst(skill)
		"holy_shield":
			_execute_holy_shield(skill)
		"divine_wave":
			_execute_divine_wave(skill)

func _execute_light_burst(skill: SkillData) -> void:
	var space_state = player.get_world_2d().direct_space_state
	var query = PhysicsShapeQueryParameters2D.new()
	var shape = CircleShape2D.new()
	shape.radius = skill.radius
	query.shape = shape
	query.transform.origin = player.position + (player.input_vector * skill.range_distance).normalized() * skill.range_distance
	
	var results = space_state.intersect_shape(query)
	for result in results:
		if result.collider.is_in_group("enemy"):
			var damage = skill.damage
			if randf() < BalanceConfig.CRITICAL_CHANCE:
				damage = int(damage * BalanceConfig.CRITICAL_MULTIPLIER)
				EventBus.damage_dealt.emit(player, result.collider, damage, true)
			else:
				EventBus.damage_dealt.emit(player, result.collider, damage, false)

func _execute_holy_shield(skill: SkillData) -> void:
	player.get_tree().create_timer(skill.duration).timeout
	# Shield logic would be implemented here

func _execute_divine_wave(skill: SkillData) -> void:
	var space_state = player.get_world_2d().direct_space_state
	var query = PhysicsShapeQueryParameters2D.new()
	var shape = RectangleShape2D.new()
	shape.size = Vector2(skill.range_distance * 2, skill.width)
	query.shape = shape
	query.transform.origin = player.position
	
	var results = space_state.intersect_shape(query)
	for result in results:
		if result.collider.is_in_group("enemy"):
			var damage = skill.damage
			if randf() < BalanceConfig.CRITICAL_CHANCE:
				damage = int(damage * BalanceConfig.CRITICAL_MULTIPLIER)
				EventBus.damage_dealt.emit(player, result.collider, damage, true)
			else:
				EventBus.damage_dealt.emit(player, result.collider, damage, false)

func _find_skill(skill_id: String) -> SkillData:
	for skill in skills:
		if skill.skill_id == skill_id:
			return skill
	return null

func is_skill_on_cooldown(skill_id: String) -> bool:
	return skill_cooldowns.has(skill_id)

func _start_cooldown(skill_id: String, duration: float) -> void:
	skill_cooldowns[skill_id] = true
	EventBus.skill_cooldown_started.emit(skill_id, duration)
	await get_tree().create_timer(duration).timeout
	skill_cooldowns.erase(skill_id)

func get_skill_cooldown_remaining(skill_id: String) -> float:
	if skill_cooldowns.has(skill_id):
		return 0.1  # Placeholder
	return 0.0
