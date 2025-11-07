extends TextureButton

var selected_item: Item

func _ready() -> void:
	pressed.connect(_handle_pressed)
	Global.inventory.inventory_updated.connect(_handle_inventory_update)

func _handle_pressed() -> void:
	if Global.inventory.items[0]:
		selected_item = Global.inventory.items[0]
	
func _input(event):
	if not selected_item: return
	
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			selected_item.use(self)

func _handle_inventory_update():
	if not Global.inventory.items[0]: selected_item = null
