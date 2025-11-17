extends Node2D

## Hero Land - Damage Number Display
## Shows floating damage numbers when entities take damage

const DamageNumberScene = preload("res://scenes/ui/damage_number.tscn") if ResourceLoader.exists("res://scenes/ui/damage_number.tscn") else null

func show_damage(position: Vector2, amount: float, is_critical: bool = false, damage_type: String = "physical") -> void:
	# Create damage number label
	var damage_label = Label.new()
	damage_label.text = str(int(amount))
	damage_label.global_position = position
	damage_label.z_index = 100

	# Style based on damage type and critical
	if is_critical:
		damage_label.add_theme_font_size_override("font_size", 24)
		damage_label.add_theme_color_override("font_color", Color.ORANGE)
	else:
		damage_label.add_theme_font_size_override("font_size", 16)
		damage_label.add_theme_color_override("font_color", get_damage_color(damage_type))

	add_child(damage_label)

	# Animate
	var tween = create_tween()
	tween.set_parallel(true)
	tween.tween_property(damage_label, "position:y", damage_label.position.y - 50, 1.0)
	tween.tween_property(damage_label, "modulate:a", 0.0, 1.0)
	tween.finished.connect(func(): damage_label.queue_free())

func get_damage_color(damage_type: String) -> Color:
	match damage_type:
		"physical":
			return Color.WHITE
		"fire", "burning":
			return Color.ORANGE_RED
		"ice", "frozen":
			return Color.CYAN
		"lightning":
			return Color.YELLOW
		"poison":
			return Color.GREEN
		"dark":
			return Color.PURPLE
		_:
			return Color.WHITE

func show_heal(position: Vector2, amount: float) -> void:
	var heal_label = Label.new()
	heal_label.text = "+" + str(int(amount))
	heal_label.global_position = position
	heal_label.z_index = 100
	heal_label.add_theme_font_size_override("font_size", 18)
	heal_label.add_theme_color_override("font_color", Color.LIME_GREEN)

	add_child(heal_label)

	var tween = create_tween()
	tween.set_parallel(true)
	tween.tween_property(heal_label, "position:y", heal_label.position.y - 40, 1.0)
	tween.tween_property(heal_label, "modulate:a", 0.0, 1.0)
	tween.finished.connect(func(): heal_label.queue_free())
