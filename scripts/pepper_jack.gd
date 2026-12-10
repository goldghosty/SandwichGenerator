extends RigidBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Global.make_vegan == false:
		if Global.toppings_list.has("Pepper Jack") == false:
			Global.toppings_list.append("Pepper Jack")
	if Global.make_vegan == true:
		if Global.toppings_list.has("Vegan Pepper Jack") == false:
			Global.toppings_list.append("Vegan Pepper Jack")
	
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
