class_name BeeManager
extends Node2D

@onready var flower_manager: Node2D = $"../FlowerManager"

# skip n calculation frames
const SKIP_FRAMES: int = 20

func _ready() -> void:
	child_entered_tree.connect(_bee_entered)
	child_exiting_tree.connect(_bee_exited)
	
	Global.bee_count = get_child_count()

func _process(delta: float):
	for bee: Bee in get_children():
		# The calculations will be more evenly spread out
		if not (Engine.get_physics_frames() + bee.TICK_OFFSET ) % ( SKIP_FRAMES + 1 ) == 0: continue
		
		bee.tick(delta)

func get_nearest_flower_to_pos(pos: Vector2):
	var nearest: Node2D
	var distance_of_nearest: float = 10000.0
	for flower: Node2D in flower_manager.get_children():
		var cur_distance = (flower.position - pos).length()
		if cur_distance < distance_of_nearest:
			distance_of_nearest = cur_distance
			nearest = flower
	return nearest

func _bee_entered(bee: Node):
	assert(bee is Bee, "Something that is not a bee 🐝 is trying to sneak into the BeeManager node.")
	Global.bee_count += 1

func _bee_exited(bee: Bee):
	Global.bee_count -= 1
