extends Node2D

@onready var build_manager: Node2D = $BuildManager
@onready var bee_manager: BeeManager = $BeeManager
@onready var flower_manager: Node2D = $FlowerManager

@export var print_fps: bool = false

func _ready() -> void:
	Global.build_place_request.connect(_handle_build_place_request)

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			var click_position: Vector2 = event.position
			var margin := 20
			
			if click_position.x > margin and click_position.x < 480-margin \
			and click_position.y > margin and click_position.y < 270-margin:
				Global.last_click_pos = click_position

func _process(delta: float) -> void:
	if not print_fps: return
	print(str(Engine.get_frames_per_second()))

func _handle_build_place_request(wich: Node):
	if wich is Bee:
		bee_manager.add_child(wich)
		return
	build_manager.add_child(wich)
