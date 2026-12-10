extends RigidBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Global.make_vegan == false:
		if Global.toppings_list.has("Swiss Cheese") == false:
			Global.toppings_list.append("Swiss Cheese")
	if Global.make_vegan == true:
		if Global.toppings_list.has("Vegan Swiss Cheese") == false:
			Global.toppings_list.append("Vegan Swiss Cheese")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
