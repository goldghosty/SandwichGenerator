extends RigidBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.base_green = "Romaine"
	if Global.toppings_list.has("Romaine Lettuce") == false:
		Global.toppings_list.append("Romaine Lettuce")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
