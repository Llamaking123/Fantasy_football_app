extends Resource
class_name ItemData

## Hero Land - Item Data Resource
## Defines properties for all items in the game

# Basic info
@export var item_id: String = ""
@export var item_name: String = "Item"
@export var description: String = ""
@export var icon_path: String = ""

# Item type
enum ItemType { WEAPON, ARMOR, CONSUMABLE, MATERIAL, QUEST, ACCESSORY }
@export var item_type: ItemType = ItemType.MATERIAL

# Rarity
enum Rarity { COMMON, UNCOMMON, RARE, EPIC, LEGENDARY }
@export var rarity: Rarity = Rarity.COMMON

# Stats and properties
@export var value: int = 1  # Sell price
@export var max_stack: int = 1  # How many can stack in one inventory slot
@export var is_tradeable: bool = true
@export var is_droppable: bool = true

# Equipment stats (for weapons/armor)
@export var stat_bonuses: Dictionary = {}  # {"strength": 5, "vitality": 3}
@export var damage: float = 0.0  # For weapons
@export var defense: float = 0.0  # For armor
@export var required_level: int = 1

# Consumable effects
@export var heal_amount: float = 0.0
@export var stamina_restore: float = 0.0
@export var buff_effects: Array[Dictionary] = []

# Weapon-specific
enum WeaponType { SWORD, AXE, SPEAR, BOW, STAFF, DAGGER }
@export var weapon_type: WeaponType = WeaponType.SWORD
@export var attack_speed: float = 1.0
@export var attack_range: float = 50.0

# Armor-specific
enum ArmorSlot { HEAD, CHEST, LEGS, HANDS, FEET }
@export var armor_slot: ArmorSlot = ArmorSlot.CHEST

func get_rarity_color() -> Color:
	match rarity:
		Rarity.COMMON:
			return Color.WHITE
		Rarity.UNCOMMON:
			return Color.LIME_GREEN
		Rarity.RARE:
			return Color.DODGER_BLUE
		Rarity.EPIC:
			return Color.PURPLE
		Rarity.LEGENDARY:
			return Color.ORANGE
	return Color.WHITE

func use_item(user: Player) -> bool:
	match item_type:
		ItemType.CONSUMABLE:
			return use_consumable(user)
		_:
			return false

func use_consumable(user: Player) -> bool:
	if heal_amount > 0:
		user.heal(heal_amount)

	if stamina_restore > 0:
		user.stamina = min(user.stamina + stamina_restore, user.max_stamina)

	# Apply buffs
	for buff in buff_effects:
		# TODO: Implement buff system
		pass

	return true
