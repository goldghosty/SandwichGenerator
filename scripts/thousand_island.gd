extends RigidBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Global.make_vegan == false:
		if Global.toppings_list.has("Thousand Island") == false:
			Global.toppings_list.append("Thousand Island")
	if Global.make_vegan == true:
		if Global.toppings_list.has("Vegan Thousand Island") == false:
			Global.toppings_list.append("Vegan Thousand Island")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
