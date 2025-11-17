# Hero Land - Architecture & Systems Documentation

## Project Philosophy

Hero Land is built with **modularity** and **extensibility** in mind. Each system is designed to work independently while integrating seamlessly with others.

## Core Architecture

### AutoLoad Singletons (Global Systems)

These are always available throughout the game via their names:

- **GameManager** - Central game state, player progression, inventory
- **CombatSystem** - Damage calculation, status effects, combat math
- **LootSystem** - Random loot generation, drop rates

### Scene-Based Architecture

The game uses Godot's scene system for composition:

```
Level Scene
├── Player (instance of player.tscn)
├── Enemies (instances of enemy scenes)
├── Environment (TileMaps, decorations)
├── Camera (GameCamera)
└── UI (PlayerHUD)
```

## System Breakdown

### 1. Player System (`scripts/player/`)

**Components:**
- `player_controller.gd` - Main character controller

**Responsibilities:**
- Movement (8-directional, normalized)
- Combat (attacks, dodge rolling)
- State machine (Idle, Moving, Attacking, Dodging, Dead)
- Stamina management
- Health management
- Invincibility frames during dodge

**State Flow:**
```
IDLE ←→ MOVING
  ↓       ↓
  ATTACKING
  ↓
DODGING → IDLE
```

### 2. Enemy System (`scripts/enemies/`)

**Components:**
- `enemy_base.gd` - Base class for all enemies

**Responsibilities:**
- AI behavior (patrol, chase, attack)
- Detection system (range-based)
- Combat (damage dealing, taking damage)
- Loot dropping
- Experience/gold rewards

**AI State Flow:**
```
IDLE → PATROL
  ↓      ↓
  CHASE → ATTACK
  ↓
HURT → (back to previous state)
  ↓
DEAD
```

**Creating Custom Enemies:**
1. Create new scene with Enemy script
2. Override specific behaviors (e.g., `perform_attack()`)
3. Set stats in Inspector
4. Define loot table

### 3. Combat System (`scripts/systems/combat_system.gd`)

**Damage Calculation Formula:**
```gdscript
Base Damage × Stat Multiplier - Defense = Final Damage
```

**Damage Types:**
- Physical (STR scaling, VIT defense)
- Magical (INT scaling)
- Elemental (Fire, Ice, Lightning)
- Dark/Poison (DoT effects)

**Critical Hits:**
- Chance = Dexterity × 1%
- Damage = Base × 2.0

**Status Effects:**
- Poison: 5 damage/sec for duration
- Bleed: 3 damage/0.5sec for duration
- Burn: 8 damage/sec for duration
- Freeze: Movement locked
- Stun: All actions locked
- Slow: Movement × 0.5

### 4. Inventory System (`scripts/systems/inventory_system.gd`)

**Features:**
- Stack-based inventory
- Configurable max slots (default: 40)
- Automatic stacking for stackable items
- Sorting (by rarity, type, name)

**Item Management:**
```gdscript
add_item(item_data, quantity) -> bool
remove_item(item_index, quantity) -> bool
get_item_count(item_data) -> int
has_item(item_data, quantity) -> bool
```

### 5. Loot System (`scripts/systems/loot_system.gd`)

**Rarity Distribution:**
- Common: 60%
- Uncommon: 25%
- Rare: 10%
- Epic: 4%
- Legendary: 1%

**Stat Scaling by Rarity:**
- Common: 1.0×
- Uncommon: 1.2×
- Rare: 1.5×
- Epic: 2.0×
- Legendary: 3.0×

### 6. Item System (`scripts/items/`)

**ItemData Resource Fields:**
- Basic: ID, name, description, icon
- Type: Weapon, Armor, Consumable, Material, Quest, Accessory
- Stats: Bonuses, damage, defense
- Mechanics: Stack size, tradeable, droppable

**Item Types:**
- **Weapon**: Damage, attack speed, range, weapon type
- **Armor**: Defense, armor slot
- **Consumable**: Heal amount, stamina restore, buffs
- **Material**: Crafting ingredients (future system)
- **Quest**: Story items
- **Accessory**: Pure stat bonuses

### 7. Camera System (`scripts/systems/camera_controller.gd`)

**Features:**
- Smooth following (lerp-based)
- Look-ahead (predicts movement direction)
- Screen shake support
- Configurable follow speed

### 8. UI System (`scripts/ui/`)

**Components:**
- `player_hud.gd` - Health, stamina, XP, gold display
- `damage_numbers.gd` - Floating combat text

## Data Flow

### Taking Damage Flow:
```
Enemy.perform_attack()
  → CombatSystem.calculate_damage()
  → Player.take_damage()
  → DamageNumbers.show_damage()
  → Update PlayerHUD
```

### Gaining Experience Flow:
```
Enemy.die()
  → GameManager.add_experience()
  → Check for level up
  → Update PlayerHUD
```

### Using Items Flow:
```
UI: Select item → ItemData.use_item()
  → Apply effects to Player
  → InventorySystem.remove_item()
  → Update UI
```

## Best Practices

### Extending the Game

**Adding New Enemy Types:**
1. Create scene inheriting from Enemy
2. Override `process_attack()` for custom behavior
3. Set stats and loot table in Inspector

**Adding New Items:**
1. Create new ItemData resource
2. Fill in properties
3. Add to loot tables or shops

**Adding New Abilities:**
1. Create script in `scripts/systems/abilities/`
2. Hook into player input handling
3. Manage cooldowns and costs

### Performance Tips

- Use object pooling for projectiles/effects
- Limit active enemies on screen
- Use visibility notifiers to pause distant enemies
- Optimize collision layers

### Code Conventions

- **Naming**: snake_case for variables/functions, PascalCase for classes
- **Comments**: Explain WHY, not WHAT
- **Signals**: Use for loose coupling between systems
- **Exports**: For designer-tweakable values
- **Constants**: SCREAMING_SNAKE_CASE

## Expansion Roadmap

### Phase 1: Core Gameplay ✅
- [x] Player movement
- [x] Enemy AI
- [x] Combat system
- [x] Inventory
- [ ] Animations
- [ ] First playable level

### Phase 2: RPG Systems
- [ ] Skill trees
- [ ] Quest system
- [ ] Dialogue system
- [ ] Shop/merchant system
- [ ] Crafting system

### Phase 3: Content
- [ ] Multiple enemy types (10+)
- [ ] Boss battles
- [ ] Dungeon generation
- [ ] Varied environments
- [ ] Equipment variety (50+ items)

### Phase 4: Polish
- [ ] Sound effects
- [ ] Music system
- [ ] Particle effects
- [ ] Menu system
- [ ] Save/load system
- [ ] Game balance

## Performance Targets

- 60 FPS minimum on low-end hardware
- Max 100 active entities on screen
- Memory: < 500MB
- Load times: < 2 seconds between areas

## Debug Commands

Add these to GameManager for testing:

```gdscript
func debug_add_gold(amount: int):
    gold += amount

func debug_set_level(level: int):
    player_level = level

func debug_add_item(item_id: String):
    # Add item to inventory
    pass
```

Access via console or debug UI (to be implemented).

---

**This architecture is designed to grow with your game. Start simple, iterate often!**
