extends Node

## Hero Land - Combat System
## Handles damage calculation, status effects, and combat mechanics

# Damage types
enum DamageType { PHYSICAL, MAGICAL, FIRE, ICE, LIGHTNING, POISON, DARK }

# Status effects
enum StatusEffect { NONE, POISONED, BLEEDING, BURNING, FROZEN, STUNNED, SLOWED }

# Damage calculation
func calculate_damage(base_damage: float, attacker_stats: Dictionary, defender_stats: Dictionary, damage_type: DamageType = DamageType.PHYSICAL) -> float:
	var damage = base_damage

	match damage_type:
		DamageType.PHYSICAL:
			# Scale with strength
			var strength_bonus = attacker_stats.get("strength", 10) / 10.0
			damage *= strength_bonus

			# Reduce by defense
			var defense = defender_stats.get("vitality", 10) * 0.5
			damage = max(damage - defense, damage * 0.2)  # Minimum 20% damage

		DamageType.MAGICAL, DamageType.FIRE, DamageType.ICE, DamageType.LIGHTNING:
			# Scale with intelligence
			var intelligence_bonus = attacker_stats.get("intelligence", 10) / 10.0
			damage *= intelligence_bonus

		DamageType.POISON, DamageType.DARK:
			# Fixed damage, scales less with stats
			var intelligence_bonus = attacker_stats.get("intelligence", 10) / 20.0
			damage *= intelligence_bonus

	# Critical hit chance based on dexterity
	var crit_chance = attacker_stats.get("dexterity", 10) * 0.01  # 1% per dex point
	if randf() < crit_chance:
		damage *= 2.0
		print("Critical hit!")

	# Add some variance
	damage *= randf_range(0.9, 1.1)

	return round(damage)

# Apply status effect
func apply_status_effect(target: Node, effect: StatusEffect, duration: float = 5.0) -> void:
	match effect:
		StatusEffect.POISONED:
			apply_poison(target, duration)
		StatusEffect.BLEEDING:
			apply_bleed(target, duration)
		StatusEffect.BURNING:
			apply_burn(target, duration)
		StatusEffect.FROZEN:
			apply_freeze(target, duration)
		StatusEffect.STUNNED:
			apply_stun(target, duration)
		StatusEffect.SLOWED:
			apply_slow(target, duration)

func apply_poison(target: Node, duration: float) -> void:
	var damage_per_tick = 5.0
	var tick_interval = 1.0
	var ticks = int(duration / tick_interval)

	for i in range(ticks):
		await target.get_tree().create_timer(tick_interval).timeout
		if is_instance_valid(target) and target.has_method("take_damage"):
			target.take_damage(damage_per_tick, "poison")

func apply_bleed(target: Node, duration: float) -> void:
	var damage_per_tick = 3.0
	var tick_interval = 0.5
	var ticks = int(duration / tick_interval)

	for i in range(ticks):
		await target.get_tree().create_timer(tick_interval).timeout
		if is_instance_valid(target) and target.has_method("take_damage"):
			target.take_damage(damage_per_tick, "bleed")

func apply_burn(target: Node, duration: float) -> void:
	var damage_per_tick = 8.0
	var tick_interval = 1.0
	var ticks = int(duration / tick_interval)

	for i in range(ticks):
		await target.get_tree().create_timer(tick_interval).timeout
		if is_instance_valid(target) and target.has_method("take_damage"):
			target.take_damage(damage_per_tick, "fire")

func apply_freeze(target: Node, duration: float) -> void:
	if target.has("move_speed"):
		var original_speed = target.move_speed
		target.move_speed = 0
		await target.get_tree().create_timer(duration).timeout
		if is_instance_valid(target):
			target.move_speed = original_speed

func apply_stun(target: Node, duration: float) -> void:
	if target.has("current_state"):
		var original_state = target.current_state
		# Implement stun state
		await target.get_tree().create_timer(duration).timeout
		if is_instance_valid(target):
			target.current_state = original_state

func apply_slow(target: Node, duration: float) -> void:
	if target.has("move_speed"):
		var original_speed = target.move_speed
		target.move_speed *= 0.5
		await target.get_tree().create_timer(duration).timeout
		if is_instance_valid(target):
			target.move_speed = original_speed

# Knockback
func apply_knockback(target: CharacterBody2D, direction: Vector2, strength: float = 300.0) -> void:
	if target.has("velocity"):
		target.velocity = direction.normalized() * strength
