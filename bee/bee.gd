class_name Bee
extends RigidBody2D

@onready var sprite: Sprite2D = $BeePlaceholder

# Value used to make bees fly more graciosly (0 > 2PI)
var _sway_factor: float = 0 :
	set(value):
		if value >= 2*PI:
			_sway_factor = 2*PI - value
		else:
			_sway_factor = value
# Value used to spread out the calculations evenly
var TICK_OFFSET: int = randi() % 60

var bee_manager: BeeManager
var velocity: int = 100 + randi() % 50
var sway_amplitude: int = 50 # px/s

func _ready() -> void:
	bee_manager = get_parent()

func tick(delta: float) -> void:
	var desired_dir: Vector2 = _determine_desired_dir()
	
	var desired_dir_perpendicular = Vector2(-desired_dir.y, desired_dir.x)
	
	var sway = desired_dir_perpendicular * cos(_sway_factor) * sway_amplitude
	var final_velocity = velocity * desired_dir + sway
	
	linear_velocity = final_velocity * delta * 100
	
	sprite.flip_h = true if sign(desired_dir.x) == 1 else false
	
	_sway_factor += delta * 100

func _determine_desired_dir():
	var dir_try: Node2D = bee_manager.get_nearest_flower_to_pos(position)
	if not dir_try: return Vector2(randf_range(-0.1,0.1), randf_range(-0.1,0.1))
	return (dir_try.position - position).normalized()
