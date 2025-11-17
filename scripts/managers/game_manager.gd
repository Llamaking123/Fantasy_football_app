extends Node

## Hero Land - Game Manager
## Global singleton for managing game state, player reference, and core systems

# Player reference
var player: Player = null

# Game state
var current_level: String = ""
var game_time: float = 0.0
var is_paused: bool = false

# Player progression
var player_level: int = 1
var player_experience: int = 0
var experience_to_next_level: int = 100

# Stats
var player_stats: Dictionary = {
	"strength": 10,
	"vitality": 10,
	"dexterity": 10,
	"intelligence": 10
}

# Inventory
var inventory: Array[Dictionary] = []
var max_inventory_size: int = 40
var equipped_items: Dictionary = {
	"weapon": null,
	"armor": null,
	"accessory_1": null,
	"accessory_2": null
}

# Currency
var gold: int = 0

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS  # Continue running when paused

func _process(delta: float) -> void:
	if not is_paused:
		game_time += delta

func add_experience(amount: int) -> void:
	player_experience += amount

	while player_experience >= experience_to_next_level:
		level_up()

func level_up() -> void:
	player_level += 1
	player_experience -= experience_to_next_level
	experience_to_next_level = int(experience_to_next_level * 1.5)

	# Grant stat points or automatic stat increases
	player_stats.strength += 2
	player_stats.vitality += 2
	player_stats.dexterity += 1
	player_stats.intelligence += 1

	# Heal player on level up
	if player:
		player.health = player.max_health
		player.stamina = player.max_stamina

	print("Level up! Now level ", player_level)

func add_item_to_inventory(item_data: Dictionary) -> bool:
	if inventory.size() >= max_inventory_size:
		return false

	inventory.append(item_data)
	return true

func remove_item_from_inventory(item_index: int) -> void:
	if item_index >= 0 and item_index < inventory.size():
		inventory.remove_at(item_index)

func equip_item(item_data: Dictionary, slot: String) -> void:
	# Unequip current item in slot
	if equipped_items[slot] != null:
		add_item_to_inventory(equipped_items[slot])

	equipped_items[slot] = item_data
	apply_item_stats(item_data)

func apply_item_stats(item_data: Dictionary) -> void:
	# Apply stat bonuses from equipped items
	if item_data.has("bonuses"):
		for stat in item_data.bonuses:
			if player_stats.has(stat):
				player_stats[stat] += item_data.bonuses[stat]

func add_gold(amount: int) -> void:
	gold += amount

func remove_gold(amount: int) -> bool:
	if gold >= amount:
		gold -= amount
		return true
	return false

func pause_game() -> void:
	is_paused = true
	get_tree().paused = true

func resume_game() -> void:
	is_paused = false
	get_tree().paused = false

func save_game() -> void:
	# TODO: Implement save system
	pass

func load_game() -> void:
	# TODO: Implement load system
	pass
