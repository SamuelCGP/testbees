class_name Item

enum item_type {BUILD, OBJECT}

var id
var type: item_type = item_type.BUILD
var quantity: int = 1
var stackable: bool = true
var cost: int = 0
var item_scene

var _properties_node: ItemProperties

func _init(item_id: String, qnt: int = 1) -> void:
	id = item_id
	item_scene = get_item_scene_from_id(item_id)
	
	if not item_scene.can_instantiate():
		push_error("ERROR: Could not instantiate item scene with id: ", item_id)
		return
	
	_properties_node = get_properties_node()
	type = _properties_node.type
	stackable = _properties_node.stackable
	if stackable: quantity = qnt
	cost = _properties_node.cost

func duplicate() -> Item:
	var new_item = Item.new(id)
	new_item.quantity = quantity
	new_item.stackable = stackable
	new_item.type = type
	new_item.cost = cost
	return new_item

func get_rpc_dict(change_quantity = null) -> Dictionary:
	return {
		"id": id,
		"type": type,
		"quantity": change_quantity if change_quantity else quantity,
		"stackable": stackable
	}

func use(user: Node):
	if not _properties_node.has_method("active_effect"): return
	_properties_node.active_effect(self, user)

func get_resource_path():
	return item_scene.resource_path

static func get_item_scene_from_id(id: String):
	return load("res://content/items/" + id + "/" + id + ".tscn")

func _get_item_scene_node(wich: String):
	var item_scene_instance = item_scene.instantiate()
	if not item_scene_instance.has_node(wich): return null
	
	var node = item_scene_instance.get_node(wich)
	if node:
		item_scene_instance.remove_child(node)
		node.owner = null
	item_scene_instance.queue_free()
	return node

func get_properties_node():
	return _get_item_scene_node("Properties")

func get_texture_rect_node():
	return _get_item_scene_node("TextureRect")
