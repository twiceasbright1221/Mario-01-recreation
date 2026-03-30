extends CharacterBody2D

const SPEED := 60.0
const GRAVITY := 900.0

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
var direction := -1
var is_dead := false

func _ready() -> void:
	sprite.play("walk")

func _physics_process(delta: float) -> void:
	if is_dead:
		return
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	# Only turn around for actual walls, not the player
	if is_on_wall():
		var turned := false
		for i in get_slide_collision_count():
			var collision := get_slide_collision(i)
			var collider := collision.get_collider()
			if collider and not collider.is_in_group("player"):
				turned = true
				break
		if turned:
			direction *= -1

	velocity.x = direction * SPEED
	sprite.flip_h = direction > 0
	move_and_slide()

func _on_stomp_zone_body_entered(body: Node) -> void:
	if is_dead:
		return
	if body.is_in_group("player"):
		stomp()
		body.velocity.y = -300.0  

func stomp() -> void:
	if is_dead:
		return
	is_dead = true
	velocity = Vector2.ZERO
	set_physics_process(false)
	await get_tree().create_timer(0.3).timeout
	queue_free()

func _on_damage_zoen_body_entered(body: Node2D) -> void:
	if is_dead:
		return
	if body.is_in_group("player"):
		stomp()
		body.die
