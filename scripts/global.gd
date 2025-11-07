extends Node

# 🐝Bee
signal spawn_bee()
signal bee_count_update()
signal bee_limit_update()
# 🌼Flower
signal flower_limit_update()
signal nearest_flower_to_pos_request(pos: Vector2)
# 🏵️Nectar
signal nectar_update()
# 🍯Honey
signal honey_update()
# 🎥Camera
signal camera_slide_request(dir: String)
# 🧱Building
signal build_place_request(wich: Node)

# 🎒Inventory
var inventory: Inventory = Inventory.new()
# 🐝Bee
var bee_count: int = 0 :
	set(value):
		bee_count = value
		bee_count_update.emit()
var bee_limit: int = 1 :
	set(value):
		bee_limit = value
		bee_limit_update.emit()
# 🌼Flower
var flower_limit: int = 10 :
	set(value):
		flower_limit = value
		flower_limit_update.emit()
# 🏵️Nectar
var nectar: int = 0 :
	set(value):
		nectar = value
		nectar_update.emit()
# 🍯Honey
var honey: int = 1 :
	set(value):
		honey = value
		honey_update.emit()

var last_click_pos: Vector2 = Vector2(480/2, 270/2)

func request_camera_slide(dir: String):
	camera_slide_request.emit(dir)

func request_build_place(wich: Node):
	build_place_request.emit(wich)

func request_nearest_flower_to_pos(pos: Vector2):
	nearest_flower_to_pos_request.emit(pos)
