extends RigidBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Global.make_vegan == false:
		if Global.toppings_list.has("Mozzarella Cheese") == false:
			Global.toppings_list.append("Mozzarella Cheese")
	if Global.make_vegan == true:
		if Global.toppings_list.has("Vegan Mozzarella Cheese") == false:
			Global.toppings_list.append("Vegan Mozzarella Cheese")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
