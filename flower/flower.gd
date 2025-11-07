class_name Flower
extends Area2D

@onready var sprite: Sprite2D = $FlowerPlaceholder
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var timer = Timer.new()

func _ready() -> void:
	# visuals PLACEHOLDER 
	sprite.flip_h = false if randi() % 2 == 1 else true
	sprite.frame_coords.x = randi() % (sprite.hframes)
	
	timer.wait_time = 5
	timer.timeout.connect(_handle_flower_destruction)
	add_child(timer)
	
	body_entered.connect(_handle_body_entered)

func _handle_body_entered(body: Node2D) -> void:
	if not body is Bee: return
	if not timer.is_stopped(): return
	
	timer.start()
	animation_player.play("polinization")

func _handle_flower_destruction():
	Global.nectar += 1
	queue_free()
