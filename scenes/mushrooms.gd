extends RigidBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Global.toppings_list.has("Grilled Mushrooms") == false:
		Global.toppings_list.append("Grilled Mushrooms")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
