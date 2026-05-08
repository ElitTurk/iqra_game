extends Node

@onready var sprite: Sprite2D = get_parent().get_node("Sprite2D")
@onready var animation_player: AnimationPlayer = get_parent().get_node("AnimationPlayer")

func update_animation(anim_type: String, direction: Vector2 = Vector2.ZERO) -> void:
	match anim_type:
		"move":
			_play_move_animation(direction)
		"attack":
			_play_attack_animation(direction)
		"skill":
			_play_skill_animation(direction)
		"hit":
			_play_hit_animation()
		"idle":
			_play_idle_animation()

func _play_move_animation(direction: Vector2) -> void:
	if direction.x > 0:
		sprite.flip_h = false
	elif direction.x < 0:
		sprite.flip_h = true

func _play_attack_animation(_direction: Vector2) -> void:
	if animation_player.has_animation("attack"):
		animation_player.play("attack")

func _play_skill_animation(_direction: Vector2) -> void:
	if animation_player.has_animation("skill"):
		animation_player.play("skill")

func _play_hit_animation() -> void:
	if animation_player.has_animation("hit"):
		animation_player.play("hit")

func _play_idle_animation() -> void:
	if animation_player.has_animation("idle"):
		animation_player.play("idle")
