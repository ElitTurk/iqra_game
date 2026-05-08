extends Resource

@export var character_id: String = ""
@export var character_name: String = ""
@export var base_hp: int = 100
@export var base_mana: int = 50
@export var base_attack: int = 10
@export var base_defense: int = 5
@export var level: int = 1
@export var experience: int = 0
@export var experience_to_next_level: int = 100
@export var skills: Array[String] = []
@export var inventory_slots: int = 20
@export var gold: int = 0

func _init(p_id: String = "", p_name: String = "", p_hp: int = 100, p_mana: int = 50) -> void:
	character_id = p_id
	character_name = p_name
	base_hp = p_hp
	base_mana = p_mana
