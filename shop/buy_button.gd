extends TextureButton

@onready var item_place: Control = $ItemPlace
@onready var price_label: Label = $PriceLabel

enum build_types {
	HIVE,
	BEE
}

@export var type_of_build: build_types = build_types.HIVE
@export var bee_or_hive_id: String
@export var quantity: int = 1

var item: Item

func _ready() -> void:
	if not bee_or_hive_id: queue_free()
	
	#match(type_of_build):
		#build_types.HIVE:
			#item = Item.new("build_hive", quantity)
		#build_types.BEE:
			#item = Item.new("place_bee", quantity)
	#
	#item._properties_node.structure_id = bee_or_hive_id
	
	pressed.connect(_handle_pressed)
	mouse_entered.connect(_handle_mouse_entered)
	mouse_exited.connect(_handle_mouse_exited)
	
	price_label.visible = false
	#item_place.add_child(item.get_texture_rect_node())

func _handle_pressed():
	if Global.honey >= item.cost:
		Global.honey -= item.cost
		Global.inventory.add_item(item)
		queue_free()

func _handle_mouse_entered():
	_update_price_label()
	price_label.visible = true

func _handle_mouse_exited():
	price_label.visible = false
	
func _update_price_label():
	#price_label.text = "🍯" + str(item.cost)
	pass
