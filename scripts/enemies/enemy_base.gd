extends CharacterBody2D
class_name Enemy

## Hero Land - Base Enemy Class
## All enemies inherit from this class

# Stats
@export var enemy_name: String = "Enemy"
@export var max_health: float = 50.0
@export var move_speed: float = 100.0
@export var attack_damage: float = 10.0
@export var attack_range: float = 50.0
@export var detection_range: float = 200.0
@export var experience_reward: int = 25
@export var gold_reward: int = 5

# Loot table
@export var loot_table: Array[Dictionary] = []

# Current state
var health: float
var target: Player = null

# AI State
enum State { IDLE, PATROL, CHASE, ATTACK, HURT, DEAD }
var current_state: State = State.IDLE

# Timers
var attack_cooldown: float = 1.5
var attack_timer: float = 0.0

# References
@onready var sprite: Sprite2D = $Sprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer if has_node("AnimationPlayer") else null
@onready var detection_area: Area2D = $DetectionArea if has_node("DetectionArea") else null

func _ready() -> void:
	health = max_health

	# Setup detection area
	if not detection_area:
		setup_detection_area()

	# Add to enemy group
	add_to_group("enemies")

func _physics_process(delta: float) -> void:
	if current_state == State.DEAD:
		return

	attack_timer -= delta

	match current_state:
		State.IDLE:
			process_idle(delta)
		State.PATROL:
			process_patrol(delta)
		State.CHASE:
			process_chase(delta)
		State.ATTACK:
			process_attack(delta)
		State.HURT:
			process_hurt(delta)

	move_and_slide()

func process_idle(delta: float) -> void:
	check_for_player()
	velocity = velocity.lerp(Vector2.ZERO, 5.0 * delta)

func process_patrol(delta: float) -> void:
	check_for_player()
	# Simple patrol logic - can be overridden
	velocity = velocity.lerp(Vector2.ZERO, 5.0 * delta)

func process_chase(delta: float) -> void:
	if not target or not is_instance_valid(target):
		current_state = State.IDLE
		return

	var direction = (target.global_position - global_position).normalized()
	var distance = global_position.distance_to(target.global_position)

	if distance > detection_range * 1.5:
		# Lost player
		target = null
		current_state = State.IDLE
	elif distance <= attack_range:
		current_state = State.ATTACK
		velocity = Vector2.ZERO
	else:
		velocity = direction * move_speed

		# Flip sprite based on movement
		if direction.x != 0:
			sprite.flip_h = direction.x < 0

func process_attack(delta: float) -> void:
	if not target or not is_instance_valid(target):
		current_state = State.IDLE
		return

	var distance = global_position.distance_to(target.global_position)

	if distance > attack_range * 1.2:
		current_state = State.CHASE
		return

	velocity = Vector2.ZERO

	if attack_timer <= 0:
		perform_attack()
		attack_timer = attack_cooldown

func process_hurt(delta: float) -> void:
	# Knockback or stun duration
	velocity = velocity.lerp(Vector2.ZERO, 10.0 * delta)
	# Return to chase after brief stun
	await get_tree().create_timer(0.3).timeout
	if current_state == State.HURT:
		current_state = State.CHASE if target else State.IDLE

func check_for_player() -> void:
	if GameManager and GameManager.player:
		var player = GameManager.player
		var distance = global_position.distance_to(player.global_position)

		if distance <= detection_range:
			target = player
			current_state = State.CHASE

func perform_attack() -> void:
	if target and is_instance_valid(target):
		target.take_damage(attack_damage, "physical")
		# TODO: Add attack animation

func take_damage(amount: float, damage_type: String = "physical") -> void:
	if current_state == State.DEAD:
		return

	health -= amount
	current_state = State.HURT

	# Visual feedback
	# TODO: Add damage flash

	if health <= 0:
		die()

func die() -> void:
	current_state = State.DEAD
	collision_layer = 0
	collision_mask = 0

	# Grant rewards
	if GameManager:
		GameManager.add_experience(experience_reward)
		GameManager.add_gold(gold_reward)

	# Drop loot
	drop_loot()

	# TODO: Play death animation
	# For now, just fade out and delete
	var tween = create_tween()
	tween.tween_property(sprite, "modulate:a", 0.0, 0.5)
	tween.tween_callback(queue_free)

func drop_loot() -> void:
	for loot_entry in loot_table:
		var chance = loot_entry.get("chance", 0.5)
		if randf() <= chance:
			# TODO: Spawn item pickup at position
			pass

func setup_detection_area() -> void:
	detection_area = Area2D.new()
	var collision = CollisionShape2D.new()
	var shape = CircleShape2D.new()
	shape.radius = detection_range
	collision.shape = shape
	detection_area.add_child(collision)
	add_child(detection_area)
