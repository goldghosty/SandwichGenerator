extends RigidBody2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.base_bread = "Sourdough"
	if Global.toppings_list.has("Sourdough Bread") == false:
		Global.toppings_list.append("Sourdough Bread")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
