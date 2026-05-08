extends Node

var quests: Dictionary = {}
var completed_quests: Array[String] = []
var active_quests: Array[String] = []

func _ready() -> void:
	_initialize_quests()
	EventBus.quest_started.connect(_on_quest_started)
	EventBus.quest_progressed.connect(_on_quest_progressed)

func _initialize_quests() -> void:
	var quest1 = QuestData.new("defeat_zulmani", "Defeat 5 Zulmani", "Defeat the Zulmani demons in Nur Sanctuary")
	quest1.objectives = [
		{"type": "defeat_enemies", "enemy_type": "zulmani", "target_count": 5, "current_count": 0}
	]
	quest1.reward_gold = 100
	quest1.reward_exp = 200
	
	var quest2 = QuestData.new("find_ancient_scroll", "Find Ancient Scroll", "Find the ancient scroll hidden in Zulmet Fortress")
	quest2.prerequisites = ["defeat_zulmani"]
	quest2.objectives = [
		{"type": "find_item", "item_id": "ancient_scroll", "found": false}
	]
	quest2.reward_gold = 200
	quest2.reward_exp = 300
	
	quests["defeat_zulmani"] = quest1
	quests["find_ancient_scroll"] = quest2

func start_quest(quest_id: String) -> bool:
	if quest_id not in quests:
		return false
	
	var quest = quests[quest_id]
	if not quest.check_prerequisites_met(completed_quests):
		return false
	
	if quest_id not in active_quests:
		active_quests.append(quest_id)
		EventBus.quest_started.emit(quest_id)
		return true
	
	return false

func progress_quest(quest_id: String, objective_key: String) -> void:
	if quest_id not in active_quests:
		return
	
	var quest = quests[quest_id]
	var objective_found = false
	
	for objective in quest.objectives:
		if objective.get("type") == objective_key:
			objective_found = true
			objective["current_count"] = objective.get("current_count", 0) + 1
			
			if objective["current_count"] >= objective.get("target_count", 1):
				_complete_quest(quest_id)
			else:
				EventBus.quest_progressed.emit(quest_id, objective_key)
			break
	
	if objective_found:
		EventBus.objective_updated.emit(quest_id, {"key": objective_key})

func _complete_quest(quest_id: String) -> bool:
	if quest_id in active_quests:
		active_quests.erase(quest_id)
		completed_quests.append(quest_id)
		
		var quest = quests[quest_id]
		EventBus.quest_completed.emit(quest_id, quest.reward_gold, quest.reward_exp)
		return true
	
	return false

func get_quest(quest_id: String) -> QuestData:
	return quests.get(quest_id)

func is_quest_active(quest_id: String) -> bool:
	return quest_id in active_quests

func is_quest_completed(quest_id: String) -> bool:
	return quest_id in completed_quests

func _on_quest_started(quest_id: String) -> void:
	pass

func _on_quest_progressed(quest_id: String, _objective: String) -> void:
	pass
