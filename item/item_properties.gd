class_name ItemProperties
extends Node

# Define them using Godot's UI
@export var type: Item.item_type = Item.item_type.BUILD
@export var stackable: bool = true
@export var cost: int = 0

## these methods should be implemented for each effect case that an item has
# func active_effect(item_ref: Item, user: Node):
