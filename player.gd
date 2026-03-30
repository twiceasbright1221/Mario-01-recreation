extends CharacterBody2D
 
const SPEED := 160.0
const JUMP_VELOCITY := -400.0
const GRAVITY := 900.0
 
var flowers_collected := 0
var spawn_position := Vector2.ZERO
var is_dead := false
 
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var hud: CanvasLayer = get_node("/root/Level/HUD")
 
signal flower_collected(total: int)
signal player_died
 
func _ready() -> void:
	spawn_position = global_position
	add_to_group("player")
 
func _physics_process(delta: float) -> void:
	if is_dead:
		return
 
	# Gravity
	if not is_on_floor():
		velocity.y += GRAVITY * delta
 
	# Jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
 
	# Horizontal movement
	var dir := Input.get_axis("move_left", "move_right")
	velocity.x = dir * SPEED
 
	# Flip sprite
	if dir != 0:
		sprite.flip_h = dir < 0
 
	# Animation
	_update_animation(dir)
	move_and_slide()
 
	# Fall death 
	if global_position.y > 400:
		die()
 
func _update_animation(dir: float) -> void:
	if not is_on_floor():
		sprite.play("jump")
	elif dir != 0:
		sprite.play("run")
	else:
		sprite.play("idle")
 
func collect_flower() -> void:
	flowers_collected += 1
	emit_signal("flower_collected", flowers_collected)
	if hud:
		hud.update_flowers(flowers_collected)
 
func die() -> void:
	if is_dead:
		return
	is_dead = true
	emit_signal("player_died")
	# Brief pause then respawn
	await get_tree().create_timer(0.8).timeout
	respawn()
 
func respawn() -> void:
	is_dead = false
	velocity = Vector2.ZERO
	global_position = spawn_position
