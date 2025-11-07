extends Bee

func _ready() -> void:
	super()
	modulate = Color.RED

func _determine_desired_dir():
	return (Global.last_click_pos - position).normalized()
