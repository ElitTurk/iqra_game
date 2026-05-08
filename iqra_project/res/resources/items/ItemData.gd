extends Resource

@export var item_id: String = ""
@export var item_name: String = ""
@export var item_description: String = ""
@export var item_type: String = ""  # weapon, armor, consumable, quest
@export var rarity: String = "common"  # common, uncommon, rare, epic, legendary
@export var stack_limit: int = 1
@export var weight: float = 0.0
@export var value: int = 0
@export var stat_bonuses: Dictionary = {}
@export var effects: Array[String] = []

func _init(p_id: String = "", p_name: String = "", p_type: String = "") -> void:
	item_id = p_id
	item_name = p_name
	item_type = p_type
