extends Resource

@export var quest_id: String = ""
@export var quest_name: String = ""
@export var quest_description: String = ""
@export var quest_giver: String = ""
@export var prerequisites: Array[String] = []
@export var objectives: Array[Dictionary] = []
@export var reward_gold: int = 100
@export var reward_exp: int = 200
@export var reward_items: Array[String] = []
@export var repeatable: bool = false

func _init(p_id: String = "", p_name: String = "", p_description: String = "") -> void:
	quest_id = p_id
	quest_name = p_name
	quest_description = p_description

func check_prerequisites_met(completed_quests: Array[String]) -> bool:
	for prereq in prerequisites:
		if prereq not in completed_quests:
			return false
	return true
