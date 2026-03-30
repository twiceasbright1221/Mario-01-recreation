extends CanvasLayer
 
@onready var flower_label: Label = $FlowerLabel
@onready var status_label: Label = $StatusLabel
 
var flower_count := 0
 
func _ready() -> void:
	update_flowers(0)
	status_label.text = ""
 
func update_flowers(count: int) -> void:
	flower_count = count
	flower_label.text = "FLOWERS: %02d" % count
 
func show_message(msg: String, duration: float = 2.0) -> void:
	status_label.text = msg
	await get_tree().create_timer(duration).timeout
	status_label.text = ""
