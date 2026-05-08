extends Resource

@export var skill_id: String = ""
@export var skill_name: String = ""
@export var skill_description: String = ""
@export var mana_cost: int = 20
@export var cooldown: float = 5.0
@export var damage: int = 15
@export var range_distance: float = 300.0
@export var radius: float = 50.0
@export var duration: float = 0.0
@export var damage_reduction: float = 0.0
@export var effects: Array[String] = []
@export var vfx_scene: String = ""
@export var sound_effect: String = ""

func _init(p_id: String = "", p_name: String = "", p_mana: int = 20, p_cooldown: float = 5.0, p_damage: int = 15) -> void:
	skill_id = p_id
	skill_name = p_name
	mana_cost = p_mana
	cooldown = p_cooldown
	damage = p_damage
