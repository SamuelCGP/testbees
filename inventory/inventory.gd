class_name Inventory
extends Node

signal inventory_updated()

var size: int = 9
var stack_limit: int = 64
var items: Array = []
var money: int = 0

func _init() -> void:
	items.resize(size)
	
	#Global.connect("inventory_add_item_request", _handle_add_item_request)
	#Global.connect("inventory_add_item_to_index_request", _handle_inventory_add_item_to_index_request)
	#Global.connect("inventory_remove_item_request", _handle_remove_item_request)
	#Global.connect("inventory_remove_item_by_index_request", _handle_remove_item_by_index_request)
	
	inventory_updated.emit()

func add_item(item: Item):
	# Try to put it in an existing stack
	if item.stackable:
		for slot_index in range(size):
			var existing = items[slot_index]
			if existing and existing.item_scene == item.item_scene:
				var space_left = stack_limit - existing.quantity
				if space_left > 0:
					var to_add = min(item.quantity, space_left)
					existing.quantity += to_add
					item.quantity -= to_add
					if item.quantity <= 0:
						inventory_updated.emit()
						return

	# Add to a empty slot if there's still some item left
	for slot_index in range(size):
		if items[slot_index] == null:
			var new_item = item.duplicate()
			new_item.quantity = min(item.quantity, stack_limit)
			items[slot_index] = new_item
			item.quantity -= new_item.quantity
			if item.quantity <= 0:
				inventory_updated.emit()
				return

	inventory_updated.emit()

func add_item_to_index(item: Item, index: int):
	items[index] = item
	inventory_updated.emit()

func remove_item(item: Item):
	# Remove from existing stack
	if item.stackable:
		for slot_index in range(size):
			var existing = items[slot_index]
			if existing and existing.item_scene == item.item_scene:
				if existing.quantity >= item.quantity:
					existing.quantity -= item.quantity
					if existing.quantity <= 0:
						items[slot_index] = null
					inventory_updated.emit()
					return
				else:
					item.quantity -= existing.quantity
					items[slot_index] = null
		return

	# Remove non-stackable item
	else:
		for i in range(items.size()):
			var current_item = items[i]
			if current_item and not current_item.stackable and current_item.item_scene == item.item_scene:
				items[i] = null
				inventory_updated.emit()
				return

func remove_item_at(index: int, quantity: int = 1):
	var item: Item = items[index]
	if not item: return
	
	if item.stackable:
		item.quantity -= quantity
		if item.quantity <= 0:
			items[index] = null
	else:
		items[index] = null
	
	inventory_updated.emit()

func add_money(quantity: int):
	money += quantity
	inventory_updated.emit()

func is_full():
	for slot in items:
		if slot == null: return false
	return true

func has_stackable_space(item: Item) -> bool:
	if not item.stackable: return false
		
	for existing in items:
		if existing and existing.item_scene == item.item_scene and existing.quantity < stack_limit:
			return true
	return false

func _handle_add_item_request(master_name: StringName, item: Item):
	if not get_parent().name == master_name: return
	add_item(item)

func _handle_inventory_add_item_to_index_request(master_name: StringName, item: Item, index: int):
	if not get_parent().name == master_name: return
	add_item_to_index(item, index)

func _handle_remove_item_request(master_name: StringName, item: Item):
	if not get_parent().name == master_name: return
	remove_item(item)

func _handle_remove_item_by_index_request(master_name: StringName, index: int, quantity: int):
	if not get_parent().name == master_name: return
	remove_item_at(index, quantity)
