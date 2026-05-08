extends Node

# ============================================
# PLAYER CONFIG
# ============================================
const PLAYER_BASE_HP: int = 100
const PLAYER_BASE_MANA: int = 50
const PLAYER_BASE_ATTACK: int = 10
const PLAYER_BASE_DEFENSE: int = 5
const PLAYER_MOVE_SPEED: float = 200.0
const PLAYER_DASH_SPEED: float = 400.0
const PLAYER_DASH_COOLDOWN: float = 1.5
const PLAYER_DASH_DURATION: float = 0.3
const PLAYER_LEVEL_UP_EXP_MULTIPLIER: int = 100

# ============================================
# MANA REGENERATION
# ============================================
const MANA_REGEN_RATE: float = 10.0
const MANA_REGEN_DELAY: float = 2.0

# ============================================
# COMBAT CONFIG
# ============================================
const CRITICAL_CHANCE: float = 0.15
const CRITICAL_MULTIPLIER: float = 1.5
const BASE_KNOCKBACK: float = 200.0

# ============================================
# ENEMY CONFIG
# ============================================
const ENEMY_FLEE_HP_THRESHOLD: float = 0.2  # 20% HP
const ENEMY_CHASE_RANGE: float = 300.0
const ENEMY_ATTACK_RANGE: float = 100.0
const ENEMY_PATROL_SPEED: float = 80.0
const ENEMY_CHASE_SPEED: float = 150.0
const ENEMY_FLEE_SPEED: float = 180.0

# Enemy Type: Zulmani (Darkness Spirit)
const ZULMANI_HP: int = 30
const ZULMANI_MANA: int = 20
const ZULMANI_ATTACK: int = 8
const ZULMANI_DEFENSE: int = 2
const ZULMANI_EXP_REWARD: int = 50
const ZULMANI_PATROL_WAIT_TIME: float = 2.0

# Enemy Type: Waswas (Whisper Devil)
const WASWAS_HP: int = 20
const WASWAS_MANA: int = 15
const WASWAS_ATTACK: int = 6
const WASWAS_DEFENSE: int = 1
const WASWAS_EXP_REWARD: int = 30
const WASWAS_PATROL_WAIT_TIME: float = 1.5

# ============================================
# SKILL SYSTEM
# ============================================
const SKILL_BASE_COOLDOWN: float = 5.0
const SKILL_BASE_MANA_COST: int = 20
const SKILL_BASE_DAMAGE: int = 15

# Skill: Light Burst (طاقة النور)
const LIGHT_BURST_MANA_COST: int = 20
const LIGHT_BURST_DAMAGE: int = 25
const LIGHT_BURST_COOLDOWN: float = 3.0
const LIGHT_BURST_RANGE: float = 300.0
const LIGHT_BURST_RADIUS: float = 50.0

# Skill: Holy Shield (درع مقدس)
const HOLY_SHIELD_MANA_COST: int = 30
const HOLY_SHIELD_COOLDOWN: float = 8.0
const HOLY_SHIELD_DURATION: float = 5.0
const HOLY_SHIELD_DAMAGE_REDUCTION: float = 0.5

# Skill: Divine Wave (موجة إلهية)
const DIVINE_WAVE_MANA_COST: int = 40
const DIVINE_WAVE_DAMAGE: int = 35
const DIVINE_WAVE_COOLDOWN: float = 6.0
const DIVINE_WAVE_RANGE: float = 400.0
const DIVINE_WAVE_WIDTH: float = 100.0

# ============================================
# QUEST CONFIG
# ============================================
const QUEST_BASE_REWARD_GOLD: int = 100
const QUEST_BASE_REWARD_EXP: int = 200

# ============================================
# UI CONFIG
# ============================================
const HUD_NOTIFICATION_LIFETIME: float = 3.0
const HUD_FONT_SIZE_LARGE: int = 32
const HUD_FONT_SIZE_NORMAL: int = 24
const HUD_FONT_SIZE_SMALL: int = 16

# ============================================
# SAVE CONFIG
# ============================================
const SAVE_PATH: String = "user://saves/"
const SAVE_FILE_NAME: String = "iqra_save_{slot}.json"

# ============================================
# AUDIO CONFIG
# ============================================
const MASTER_VOLUME: float = 0.8
const MUSIC_VOLUME: float = 0.6
const SFX_VOLUME: float = 0.8
const VOICE_VOLUME: float = 0.9

# ============================================
# HELPER FUNCTIONS
# ============================================

func get_enemy_stats(enemy_type: String) -> Dictionary:
	match enemy_type:
		"zulmani":
			return {
				"hp": ZULMANI_HP,
				"mana": ZULMANI_MANA,
				"attack": ZULMANI_ATTACK,
				"defense": ZULMANI_DEFENSE,
				"exp_reward": ZULMANI_EXP_REWARD
			}
		"waswas":
			return {
				"hp": WASWAS_HP,
				"mana": WASWAS_MANA,
				"attack": WASWAS_ATTACK,
				"defense": WASWAS_DEFENSE,
				"exp_reward": WASWAS_EXP_REWARD
			}
	return {}

func get_skill_config(skill_id: String) -> Dictionary:
	match skill_id:
		"light_burst":
			return {
				"mana_cost": LIGHT_BURST_MANA_COST,
				"damage": LIGHT_BURST_DAMAGE,
				"cooldown": LIGHT_BURST_COOLDOWN,
				"range": LIGHT_BURST_RANGE,
				"radius": LIGHT_BURST_RADIUS
			}
		"holy_shield":
			return {
				"mana_cost": HOLY_SHIELD_MANA_COST,
				"cooldown": HOLY_SHIELD_COOLDOWN,
				"duration": HOLY_SHIELD_DURATION,
				"damage_reduction": HOLY_SHIELD_DAMAGE_REDUCTION
			}
		"divine_wave":
			return {
				"mana_cost": DIVINE_WAVE_MANA_COST,
				"damage": DIVINE_WAVE_DAMAGE,
				"cooldown": DIVINE_WAVE_COOLDOWN,
				"range": DIVINE_WAVE_RANGE,
				"width": DIVINE_WAVE_WIDTH
			}
	return {}
