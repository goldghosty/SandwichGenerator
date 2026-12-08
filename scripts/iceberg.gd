extends RigidBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.base_green = "Iceberg"
	if Global.toppings_list.has("Iceberg Lettuce") == false:
		Global.toppings_list.append("Iceberg Lettuce")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
