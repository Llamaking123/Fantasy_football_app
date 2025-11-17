extends CanvasLayer
class_name PlayerHUD

## Hero Land - Player HUD
## Displays health, stamina, experience, and other player stats

@onready var health_bar: ProgressBar = $MarginContainer/VBoxContainer/HealthBar
@onready var stamina_bar: ProgressBar = $MarginContainer/VBoxContainer/StaminaBar
@onready var experience_bar: ProgressBar = $MarginContainer/VBoxContainer/ExperienceBar
@onready var level_label: Label = $MarginContainer/VBoxContainer/LevelLabel
@onready var gold_label: Label = $MarginContainer/VBoxContainer/GoldLabel

func _ready() -> void:
	# Make sure HUD is always on top
	layer = 100

func _process(delta: float) -> void:
	update_hud()

func update_hud() -> void:
	if not GameManager:
		return

	# Update player stats
	if GameManager.player:
		var player = GameManager.player

		# Health bar
		if health_bar:
			health_bar.max_value = player.max_health
			health_bar.value = player.health

		# Stamina bar
		if stamina_bar:
			stamina_bar.max_value = player.max_stamina
			stamina_bar.value = player.stamina

	# Experience bar
	if experience_bar and GameManager:
		experience_bar.max_value = GameManager.experience_to_next_level
		experience_bar.value = GameManager.player_experience

	# Level
	if level_label and GameManager:
		level_label.text = "Level " + str(GameManager.player_level)

	# Gold
	if gold_label and GameManager:
		gold_label.text = "Gold: " + str(GameManager.gold)
