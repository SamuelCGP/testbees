extends RichTextLabel

func _ready() -> void:
	Global.bee_count_update.connect(_handle_update)
	Global.bee_limit_update.connect(_handle_update)
	Global.honey_update.connect(_handle_update)
	_handle_update()

func _handle_update() -> void:
	text = \
	"[img=top]res://content/icons/bee.png[/img] " + str(Global.bee_count) + "/" + str(Global.bee_limit) + "\n"\
	+ "[img=top]res://content/icons/resources/nectar.png[/img] " + str(Global.nectar) + "\n"\
	+ (("[img=top]res://content/icons/resources/honey.png[/img] " + str(Global.honey)) if Global.honey else "")
	
