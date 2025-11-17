extends Camera2D
class_name GameCamera

## Hero Land - Camera Controller
## Smooth camera following with screen shake support

@export var follow_speed: float = 5.0
@export var look_ahead_distance: float = 50.0
@export var enable_screen_shake: bool = true

var target: Node2D = null
var shake_strength: float = 0.0
var shake_decay: float = 5.0

func _ready() -> void:
	# Set as current camera
	make_current()

	# Find player
	await get_tree().create_timer(0.1).timeout
	if GameManager and GameManager.player:
		target = GameManager.player

func _process(delta: float) -> void:
	if not target or not is_instance_valid(target):
		return

	# Smooth follow
	var target_position = target.global_position

	# Add look-ahead based on player velocity
	if target.has("velocity"):
		target_position += target.velocity.normalized() * look_ahead_distance

	global_position = global_position.lerp(target_position, follow_speed * delta)

	# Screen shake
	if shake_strength > 0:
		offset = Vector2(
			randf_range(-shake_strength, shake_strength),
			randf_range(-shake_strength, shake_strength)
		)
		shake_strength = max(shake_strength - shake_decay * delta, 0)
	else:
		offset = Vector2.ZERO

func shake(strength: float = 10.0) -> void:
	if enable_screen_shake:
		shake_strength = strength

func set_target(new_target: Node2D) -> void:
	target = new_target
