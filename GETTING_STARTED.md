# Getting Started with Hero Land

## Quick Start Guide

### 1. Install Godot
1. Go to https://godotengine.org/download
2. Download **Godot 4.3** (or newer)
3. Extract and run the application

### 2. Open the Project
1. Launch Godot
2. Click **"Import"** in the Project Manager
3. Navigate to this folder and select `project.godot`
4. Click **"Import & Edit"**

### 3. Understanding the Project

When the editor opens, you'll see:

**Left Panel (FileSystem)**: All your game files organized by folder
**Center (Viewport)**: Where you'll see and edit your scenes
**Right Panel (Inspector)**: Properties of selected objects
**Bottom (Output/Debugger)**: Console messages and debugging tools

## Your First Steps

### Creating a Test Scene

1. **Create the Player Scene**:
   - In FileSystem, navigate to `scenes/player/`
   - Right-click → New Scene
   - Choose "2D Scene"
   - Click the root node and rename it to "Player"
   - Click the chain icon to attach the script: `scripts/player/player_controller.gd`

2. **Add Required Nodes**:
   - Click the "+" button to add child nodes to Player:
     - Add **Sprite2D** (for the player visual)
     - Add **CollisionShape2D** (for collision detection)
     - Add **AnimationPlayer** (for animations)

3. **Configure Collision**:
   - Select the CollisionShape2D
   - In Inspector, click "Shape" → New CapsuleShape2D
   - Adjust the size in the viewport

4. **Add a Placeholder Sprite**:
   - Select Sprite2D
   - In Inspector → Texture → Quick Load
   - For now, you can use the `icon.svg` as a temporary sprite

5. **Save the Scene**:
   - Ctrl+S (or Cmd+S on Mac)
   - Save as `scenes/player/player.tscn`

### Creating a Simple Level

1. **Create Level Scene**:
   - Right-click `scenes/levels/` → New Scene → 2D Scene
   - Name the root node "Level1"

2. **Add Camera**:
   - Add a **Camera2D** child node
   - Attach script: `scripts/systems/camera_controller.gd`
   - In Inspector, enable "Enabled"

3. **Add the Player**:
   - Drag your `player.tscn` from FileSystem into the viewport
   - This creates an instance of the player in your level

4. **Add a Floor** (temporary):
   - Add a **StaticBody2D** as a child of Level1
   - Add a **CollisionShape2D** as child of StaticBody2D
   - Add a **ColorRect** as child of StaticBody2D for visualization
   - Set the collision shape to a RectangleShape2D
   - Stretch it across the bottom of the screen

5. **Save the Scene**:
   - Save as `scenes/levels/level_1.tscn`

### Testing Your Game

1. **Set Main Scene**:
   - Click Project → Project Settings
   - Under Application → Run, set Main Scene to your level scene
   - Or: Click the "Play" button, it will ask you to select the main scene

2. **Run the Game**:
   - Press **F5** or click the Play button (▶)
   - Use WASD to move!
   - Press Space to attack (no animation yet, but it works)
   - Press Shift to dodge

## Next Steps

### Adding Art

The game currently has no graphics. You'll need to add:

1. **Player Sprites**:
   - Create or find pixel art sprites (16x16 or 32x32 recommended)
   - Save them in `assets/sprites/player/`
   - Common sprites needed: idle, walk (4-8 frames), attack, dodge, hurt

2. **Tileset for Levels**:
   - Create ground/wall tiles
   - Save in `assets/tilesets/`
   - In Godot: Create a TileMap node and import your tileset

3. **Enemy Sprites**:
   - Save in `assets/sprites/enemies/`
   - Each enemy type needs: idle, walk, attack, death animations

### Free Art Resources

- **OpenGameArt.org** - Free game assets
- **itch.io** (search "pixel art" + "free") - Many free asset packs
- **Kenney.nl** - High-quality free assets

### Adding Your First Enemy

1. Create a new scene based on the `Enemy` class
2. Attach the `scripts/enemies/enemy_base.gd` script
3. Add Sprite2D, CollisionShape2D, DetectionArea
4. Configure stats in the Inspector
5. Place in your level and test!

### Understanding the Code

All scripts are heavily commented. Key files:

- `scripts/player/player_controller.gd` - Movement, combat, states
- `scripts/managers/game_manager.gd` - Global game state (autoload)
- `scripts/enemies/enemy_base.gd` - AI and enemy behavior
- `scripts/systems/combat_system.gd` - Damage calculations

### Setting Up AutoLoad (Important!)

For the game systems to work, you need to set up AutoLoad:

1. Project → Project Settings → AutoLoad tab
2. Add these scripts as singletons:
   - `GameManager`: `scripts/managers/game_manager.gd`
   - `CombatSystem`: `scripts/systems/combat_system.gd`
   - `LootSystem`: `scripts/systems/loot_system.gd`

## Common Issues

**Player won't move**: Check that the script is attached and there are no errors in the Output panel

**Can't see anything**: Make sure you have a Camera2D in the scene

**Collision not working**: Ensure both player and ground have collision shapes set up

**Errors on play**: Check the Output/Debugger panel (bottom) for error messages

## Learning Resources

- **Official Godot Docs**: https://docs.godotengine.org/
- **GDScript Basics**: https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/gdscript_basics.html
- **Your First 2D Game**: https://docs.godotengine.org/en/stable/getting_started/first_2d_game/

## Need Help?

- Check the comments in the scripts
- Read the Godot documentation
- Search the Godot Forums or Discord
- Most issues with this project will be about missing art assets or configuration

**Happy game dev! 🎮**
