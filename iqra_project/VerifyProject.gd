extends EditorScript

# Verify all critical files exist
func _run() -> void:
	var files = [
		"res://autoloads/EventBus.gd",
		"res://autoloads/GameManager.gd",
		"res://autoloads/SaveSystem.gd",
		"res://autoloads/AudioManager.gd",
		"res://autoloads/BalanceConfig.gd",
		"res://scenes/player/Player.gd",
		"res://scenes/player/Player.tscn",
		"res://scenes/enemies/EnemyBase.gd",
		"res://scenes/enemies/EnemyBase.tscn",
		"res://scenes/main/Main.gd",
		"res://scenes/main/Main.tscn",
		"res://scenes/ui/HUD.gd",
		"res://scenes/ui/HUD.tscn",
		"res://systems/quest_system/QuestManager.gd",
		"res://resources/skills/SkillData.gd",
		"res://resources/characters/CharacterStats.gd",
		"res://resources/items/ItemData.gd",
		"res://resources/quests/QuestData.gd"
	]
	
	var missing = []
	for file in files:
		if not ResourceLoader.exists(file):
			missing.append(file)
	
	if missing.is_empty():
		print("✓ All critical files present!")
	else:
		print("✗ Missing files: ", missing)
