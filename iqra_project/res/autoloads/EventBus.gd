extends Node

# ============================================
# PLAYER SIGNALS
# ============================================
signal player_spawned(player: Node2D)
signal player_died
signal player_leveled_up(new_level: int)
signal player_health_changed(current: int, max: int)
signal player_mana_changed(current: int, max: int)
signal player_experience_changed(current: int, next_level_exp: int)
signal player_position_changed(position: Vector2)

# ============================================
# COMBAT SIGNALS
# ============================================
signal damage_dealt(attacker: Node, target: Node, amount: int, is_critical: bool)
signal healing_applied(target: Node, amount: int)
signal skill_executed(skill_id: String, caster: Node)
signal skill_cooldown_started(skill_id: String, duration: float)
signal skill_hit_registered(skill_id: String, targets: Array)

# ============================================
# ENEMY SIGNALS
# ============================================
signal enemy_spawned(enemy: Node)
signal enemy_died(enemy: Node, exp_reward: int)
signal enemy_state_changed(enemy: Node, new_state: String)
signal enemy_health_changed(enemy: Node, current: int, max: int)

# ============================================
# QUEST SIGNALS
# ============================================
signal quest_started(quest_id: String)
signal quest_progressed(quest_id: String, objective: String)
signal quest_completed(quest_id: String, reward_gold: int, reward_exp: int)
signal quest_failed(quest_id: String)
signal objective_updated(quest_id: String, objective_data: Dictionary)

# ============================================
# ITEM SIGNALS
# ============================================
signal item_acquired(item_id: String, quantity: int)
signal item_used(item_id: String)
signal item_dropped(item_id: String, position: Vector2)
signal inventory_changed

# ============================================
# UI SIGNALS
# ============================================
signal hud_notification(message: String, duration: float)
signal menu_opened(menu_name: String)
signal menu_closed(menu_name: String)
signal game_paused
signal game_resumed

# ============================================
# GAME STATE SIGNALS
# ============================================
signal game_started
signal game_loading
signal game_loaded
signal game_saved
signal map_changed(map_name: String)
signal audio_volume_changed(bus: String, volume: float)

# ============================================
# AUDIO SIGNALS
# ============================================
signal play_sound(sfx_id: String, position: Vector2)
signal play_music(track_id: String, fade_in: float)
signal stop_music(fade_out: float)
