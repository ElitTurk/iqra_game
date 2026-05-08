@tool
extends EditorScript
class_name AssetImporter

var manifest_path: String = "res://assets/godot_manifest.json"

func _run() -> void:
	if not ResourceLoader.exists(manifest_path):
		print("AssetImporter: Manifest not found at ", manifest_path)
		return
	
	var manifest = load(manifest_path)
	if manifest == null:
		print("AssetImporter: Failed to load manifest")
		return
	
	_process_skills(manifest)
	_process_items(manifest)
	_process_quests(manifest)
	print("AssetImporter: Resource generation complete!")

func _process_skills(manifest: Dictionary) -> void:
	var skills = manifest.get("skills", [])
	
	for skill_def in skills:
		var skill = SkillData.new(
			skill_def.get("id", ""),
			skill_def.get("name", ""),
			skill_def.get("mana_cost", 20),
			skill_def.get("cooldown", 5.0),
			skill_def.get("damage", 15)
		)
		
		skill.skill_description = skill_def.get("description", "")
		skill.range_distance = skill_def.get("range", 300.0)
		skill.radius = skill_def.get("radius", 50.0)
		skill.vfx_scene = skill_def.get("vfx_scene", "")
		skill.sound_effect = skill_def.get("sound_effect", "")
		
		var save_path = "res://resources/skills/%s.tres" % skill_def.get("id", "skill")
		ResourceSaver.save(skill, save_path)
		print("Created skill resource: ", save_path)

func _process_items(manifest: Dictionary) -> void:
	var items = manifest.get("items", [])
	
	for item_def in items:
		var item = ItemData.new(
			item_def.get("id", ""),
			item_def.get("name", ""),
			item_def.get("type", "")
		)
		
		item.item_description = item_def.get("description", "")
		item.rarity = item_def.get("rarity", "common")
		item.stack_limit = item_def.get("stack_limit", 1)
		item.value = item_def.get("value", 0)
		item.stat_bonuses = item_def.get("stat_bonuses", {})
		
		var save_path = "res://resources/items/%s.tres" % item_def.get("id", "item")
		ResourceSaver.save(item, save_path)
		print("Created item resource: ", save_path)

func _process_quests(manifest: Dictionary) -> void:
	var quests = manifest.get("quests", [])
	
	for quest_def in quests:
		var quest = QuestData.new(
			quest_def.get("id", ""),
			quest_def.get("name", ""),
			quest_def.get("description", "")
		)
		
		quest.quest_giver = quest_def.get("giver", "")
		quest.prerequisites = quest_def.get("prerequisites", [])
		quest.objectives = quest_def.get("objectives", [])
		quest.reward_gold = quest_def.get("reward_gold", 100)
		quest.reward_exp = quest_def.get("reward_exp", 200)
		quest.reward_items = quest_def.get("reward_items", [])
		quest.repeatable = quest_def.get("repeatable", false)
		
		var save_path = "res://resources/quests/%s.tres" % quest_def.get("id", "quest")
		ResourceSaver.save(quest, save_path)
		print("Created quest resource: ", save_path)
