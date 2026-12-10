extends RigidBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.base_bread = "Pumpernickel"
	if Global.toppings_list.has("Pumpernickel Bread") == false:
		Global.toppings_list.append("Pumpernickel Bread")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
