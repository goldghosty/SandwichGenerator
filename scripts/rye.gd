extends RigidBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.base_bread = "Rye"
	print (Global.base_bread)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
