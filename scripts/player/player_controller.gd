extends CharacterBody2D
class_name Player

## Hero Land - Player Controller
## Handles player movement, combat, and core interactions

# Stats
@export var max_health: float = 100.0
@export var max_stamina: float = 100.0
@export var move_speed: float = 200.0
@export var dodge_speed: float = 400.0
@export var dodge_duration: float = 0.3
@export var dodge_cost: float = 25.0

# Current state
var health: float
var stamina: float
var stamina_regen: float = 20.0  # Per second

# State machine
enum State { IDLE, MOVING, ATTACKING, DODGING, DEAD }
var current_state: State = State.IDLE

# Dodge system
var dodge_timer: float = 0.0
var dodge_direction: Vector2 = Vector2.ZERO
var is_invulnerable: bool = false

# References
@onready var sprite: Sprite2D = $Sprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var collision_shape: CollisionShape2D = $CollisionShape2D

func _ready() -> void:
	health = max_health
	stamina = max_stamina

	# Connect to game manager
	if GameManager:
		GameManager.player = self

func _physics_process(delta: float) -> void:
	match current_state:
		State.IDLE, State.MOVING:
			handle_movement(delta)
			handle_combat(delta)
			handle_dodge(delta)
		State.DODGING:
			process_dodge(delta)
		State.ATTACKING:
			# Reduced movement during attack
			velocity = velocity.lerp(Vector2.ZERO, 10.0 * delta)
		State.DEAD:
			velocity = Vector2.ZERO

	# Regenerate stamina
	if stamina < max_stamina and current_state != State.DODGING:
		stamina = min(stamina + stamina_regen * delta, max_stamina)

	move_and_slide()

func handle_movement(delta: float) -> void:
	var input_vector = Vector2(
		Input.get_action_strength("move_right") - Input.get_action_strength("move_left"),
		Input.get_action_strength("move_down") - Input.get_action_strength("move_up")
	).normalized()

	if input_vector.length() > 0:
		velocity = input_vector * move_speed
		current_state = State.MOVING

		# Flip sprite based on movement direction
		if input_vector.x != 0:
			sprite.flip_h = input_vector.x < 0
	else:
		velocity = velocity.lerp(Vector2.ZERO, 10.0 * delta)
		if current_state == State.MOVING:
			current_state = State.IDLE

func handle_combat(delta: float) -> void:
	if Input.is_action_just_pressed("attack"):
		perform_attack()

func handle_dodge(delta: float) -> void:
	if Input.is_action_just_pressed("dodge") and stamina >= dodge_cost:
		start_dodge()

func perform_attack() -> void:
	current_state = State.ATTACKING
	# TODO: Implement attack animation and hitbox
	# For now, just return to idle after a short delay
	await get_tree().create_timer(0.4).timeout
	if current_state == State.ATTACKING:
		current_state = State.IDLE

func start_dodge() -> void:
	stamina -= dodge_cost
	current_state = State.DODGING
	is_invulnerable = true
	dodge_timer = dodge_duration

	# Get dodge direction from current input or last facing direction
	var input_vector = Vector2(
		Input.get_action_strength("move_right") - Input.get_action_strength("move_left"),
		Input.get_action_strength("move_down") - Input.get_action_strength("move_up")
	).normalized()

	dodge_direction = input_vector if input_vector.length() > 0 else Vector2.RIGHT * (-1 if sprite.flip_h else 1)

func process_dodge(delta: float) -> void:
	dodge_timer -= delta
	velocity = dodge_direction * dodge_speed

	if dodge_timer <= 0:
		current_state = State.IDLE
		is_invulnerable = false

func take_damage(amount: float, damage_type: String = "physical") -> void:
	if is_invulnerable or current_state == State.DEAD:
		return

	health -= amount

	# Visual feedback
	# TODO: Add damage flash effect

	if health <= 0:
		die()
	else:
		# Damage knockback could be added here
		pass

func heal(amount: float) -> void:
	health = min(health + amount, max_health)

func die() -> void:
	current_state = State.DEAD
	# TODO: Play death animation
	# TODO: Show game over screen
	print("Player died!")

func interact() -> void:
	# Raycast or area check for nearby interactables
	pass
