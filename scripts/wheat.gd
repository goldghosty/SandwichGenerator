extends RigidBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.base_bread = "Wheat"
	if Global.toppings_list.has("Wheat Bread") == false:
		Global.toppings_list.append("Wheat Bread")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
