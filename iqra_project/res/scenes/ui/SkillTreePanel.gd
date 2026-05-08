extends Control

@onready var skill_container: VBoxContainer = $ScrollContainer/VBoxContainer

var skills_available: Array[SkillData] = []
var skills_learned: Array[String] = []

func _ready() -> void:
	visible = false
	EventBus.skill_executed.connect(_on_skill_executed)

func open() -> void:
	visible = true
	_refresh_skill_tree()
	EventBus.menu_opened.emit("SkillTree")

func close() -> void:
	visible = false
	EventBus.menu_closed.emit("SkillTree")

func _refresh_skill_tree() -> void:
	for child in skill_container.get_children():
		child.queue_free()
	
	var light_burst = SkillData.new("light_burst", "طاقة النور", BalanceConfig.LIGHT_BURST_MANA_COST, BalanceConfig.LIGHT_BURST_COOLDOWN, BalanceConfig.LIGHT_BURST_DAMAGE)
	var holy_shield = SkillData.new("holy_shield", "درع مقدس", BalanceConfig.HOLY_SHIELD_MANA_COST, BalanceConfig.HOLY_SHIELD_COOLDOWN, 0)
	var divine_wave = SkillData.new("divine_wave", "موجة إلهية", BalanceConfig.DIVINE_WAVE_MANA_COST, BalanceConfig.DIVINE_WAVE_COOLDOWN, BalanceConfig.DIVINE_WAVE_DAMAGE)
	
	skills_available = [light_burst, holy_shield, divine_wave]
	
	for skill in skills_available:
		var skill_button = Button.new()
		skill_button.text = "%s (%d Mana)" % [skill.skill_name, skill.mana_cost]
		skill_button.pressed.connect(func(): _learn_skill(skill.skill_id))
		skill_container.add_child(skill_button)

func _learn_skill(skill_id: String) -> void:
	if skill_id not in skills_learned:
		skills_learned.append(skill_id)
		EventBus.hud_notification.emit("Skill learned: %s" % skill_id, 2.0)
		_refresh_skill_tree()

func _on_skill_executed(skill_id: String, _caster: Node) -> void:
	pass
