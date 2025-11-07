extends Camera2D

func _ready() -> void:
	Global.camera_slide_request.connect(slide)

func slide(dir: String) -> void:
	match(dir):
		"top":
			position -= Vector2(0,270)
		"bottom":
			position += Vector2(0,270)
		"left":
			position -= Vector2(480,0)
		"right":
			position += Vector2(480,0)
