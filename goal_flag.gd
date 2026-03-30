extends Area2D
 
var triggered := false
 
func _on_body_entered(body: Node) -> void:
	if triggered:
		return
	if body.is_in_group("player"):
		triggered = true
		get_tree().change_scene_to_file("res://Cutscene_Outro.tscn")
