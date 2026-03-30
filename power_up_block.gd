extends StaticBody2D
 
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
 
var used := false
 
func _on_area_hit(body: Node) -> void:
	if used:
		return
	if not body.is_in_group("player"):
		return
	if body.velocity.y < 0:
		_activate(body)
 
func _activate(player: Node) -> void:
	used = true
	player.collect_flower()
	sprite.play("used")
	var tween := create_tween()
	tween.tween_property(self, "position", position + Vector2(0, -6), 0.08)
	tween.tween_property(self, "position", position, 0.08)


func _on_bump_detector_body_entered(body: Node2D) -> void:
	if used:
		return
	if not body.is_in_group("player"):
		return
	if body.velocity.y < 0:
		_activate(body)
