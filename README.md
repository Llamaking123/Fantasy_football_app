# Hero Land

A dark 2D action RPG combining classic Zelda-style gameplay with modern Diablo-inspired themes and systems.

## 🎮 Game Overview

Hero Land is a top-down action RPG featuring:
- **Zelda-style exploration and combat** - Dungeons, puzzles, and real-time action combat
- **Diablo-inspired darkness** - Dark fantasy themes, loot systems, and challenging enemies
- **Modern RPG systems** - Character stats, skill trees, inventory management, and crafting

## 🚀 Getting Started

### Prerequisites
- [Godot 4.3+](https://godotengine.org/download) (free download)

### Opening the Project
1. Download and install Godot 4
2. Open the Godot Project Manager
3. Click "Import" and select this folder
4. Click "Import & Edit"

### Controls
- **WASD / Arrow Keys** - Movement
- **Space / Left Click** - Attack
- **Shift** - Dodge/Roll
- **E** - Interact
- **I** - Inventory
- **1-4** - Skills/Abilities
- **ESC** - Pause Menu

## 📁 Project Structure

```
Hero Land/
├── project.godot          # Main project configuration
├── scenes/                # Scene files (.tscn)
│   ├── main/             # Main menu, game over, etc.
│   ├── player/           # Player character scenes
│   ├── enemies/          # Enemy character scenes
│   ├── levels/           # Game levels and dungeons
│   ├── ui/               # UI elements and menus
│   └── items/            # Item and loot scenes
├── scripts/              # GDScript files (.gd)
│   ├── player/           # Player-related scripts
│   ├── enemies/          # Enemy AI and behavior
│   ├── systems/          # Core game systems
│   ├── items/            # Item and inventory logic
│   └── managers/         # Global managers (save, audio, etc.)
├── assets/               # Game assets
│   ├── sprites/          # Character and object sprites
│   ├── tilesets/         # Tileset images
│   ├── audio/            # Music and sound effects
│   ├── fonts/            # UI fonts
│   └── vfx/              # Visual effects and particles
└── resources/            # Godot resources (.tres)
    ├── items/            # Item definitions
    ├── enemies/          # Enemy stats and data
    └── skills/           # Skill and ability data
```

## 🎯 Core Systems

### Player System
- **Health/Stamina** - Resource management during combat
- **Stats** - Strength, Vitality, Dexterity, Intelligence
- **Equipment** - Weapons, armor, accessories
- **Skills** - Unlockable abilities and combos

### Combat System
- **Real-time Action** - Dodge, attack, and use skills
- **Enemy AI** - Varied behaviors and attack patterns
- **Damage Types** - Physical, Magical, Elemental
- **Status Effects** - Poison, Bleed, Slow, etc.

### Loot System
- **Rarity Tiers** - Common, Uncommon, Rare, Epic, Legendary
- **Random Stats** - Procedurally generated item properties
- **Drop Tables** - Enemy-specific loot pools
- **Crafting** - Combine materials to create items

### Progression
- **Experience/Leveling** - Gain XP from enemies and quests
- **Skill Trees** - Choose your playstyle
- **Dungeon Difficulty** - Scaling challenges and rewards

## 🛠️ Development Roadmap

### Phase 1: Core Mechanics (Current)
- [x] Project structure setup
- [ ] Player movement and animation
- [ ] Basic combat system
- [ ] Simple enemy AI
- [ ] Camera system

### Phase 2: Systems
- [ ] Inventory and equipment
- [ ] Stats and leveling
- [ ] Save/load system
- [ ] Item drops and loot
- [ ] UI framework

### Phase 3: Content
- [ ] First dungeon level
- [ ] Enemy variety (5+ types)
- [ ] Boss encounters
- [ ] Item pool (weapons, armor, consumables)
- [ ] Environmental puzzles

### Phase 4: Polish
- [ ] Sound effects and music
- [ ] Particle effects
- [ ] Menu system
- [ ] Game balance
- [ ] Playtesting and bug fixes

## 🎨 Art Style

- **Pixel Art** - 16x16 or 32x32 sprites
- **Dark Palette** - Muted colors, heavy shadows
- **Gothic Fantasy** - Castles, crypts, haunted forests
- **Atmospheric Lighting** - Torches, magic effects, ambient darkness

## 📝 Notes for Developers

- All scripts use GDScript (Python-like syntax)
- Scene structure follows Godot best practices
- Global systems managed via AutoLoad singletons
- Resource-based data for easy modding/balancing
- Comment your code and use clear naming conventions

## 🤝 Contributing

This is a solo/learning project, but feedback and suggestions are welcome!

## 📄 License

This project is for educational/personal use. Assets should be replaced with properly licensed alternatives for commercial release.

---

**Built with Godot 4 - Free, Open Source, Powerful** 🚀
