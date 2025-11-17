extends Node

## Hero Land - Loot System
## Handles loot generation and drop rates

# Rarity drop chances (from common enemies)
const RARITY_CHANCES = {
	ItemData.Rarity.COMMON: 0.60,      # 60%
	ItemData.Rarity.UNCOMMON: 0.25,    # 25%
	ItemData.Rarity.RARE: 0.10,        # 10%
	ItemData.Rarity.EPIC: 0.04,        # 4%
	ItemData.Rarity.LEGENDARY: 0.01    # 1%
}

func generate_random_item(enemy_level: int = 1) -> ItemData:
	# Determine rarity first
	var rarity = roll_rarity()

	# TODO: Load actual item pools from resources
	# For now, return null (placeholder)
	return null

func roll_rarity() -> ItemData.Rarity:
	var roll = randf()
	var cumulative = 0.0

	# Check from highest rarity to lowest
	for rarity in [
		ItemData.Rarity.LEGENDARY,
		ItemData.Rarity.EPIC,
		ItemData.Rarity.RARE,
		ItemData.Rarity.UNCOMMON,
		ItemData.Rarity.COMMON
	]:
		cumulative += RARITY_CHANCES[rarity]
		if roll <= cumulative:
			return rarity

	return ItemData.Rarity.COMMON

func generate_item_stats(base_item: ItemData, rarity: ItemData.Rarity) -> Dictionary:
	var stats = base_item.stat_bonuses.duplicate()

	# Apply rarity multipliers
	var multiplier = 1.0
	match rarity:
		ItemData.Rarity.UNCOMMON:
			multiplier = 1.2
		ItemData.Rarity.RARE:
			multiplier = 1.5
		ItemData.Rarity.EPIC:
			multiplier = 2.0
		ItemData.Rarity.LEGENDARY:
			multiplier = 3.0

	# Scale stats
	for stat in stats:
		stats[stat] = int(stats[stat] * multiplier * randf_range(0.9, 1.1))

	return stats

func spawn_item_pickup(item_data: ItemData, position: Vector2) -> void:
	# TODO: Create and spawn item pickup node at position
	pass
