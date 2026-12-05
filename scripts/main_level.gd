extends Node2D
@onready var base_list: Label = $BaseList

@onready var extras_list: Label = $ExtrasList

@export var instanced_scenes_bread: Array[PackedScene] = []
@export var instanced_scenes_toppings: Array[PackedScene] = []
@export var instanced_topper: Array[PackedScene] = []
@export var spawn_count_bread: int = 1
@export var spawn_count_toppings: int = 2
@export var spawn_count_topper: int = 1
@export var spawn_size: Vector2 = Vector2(200,200)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#generate_sandwich()
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	base_list.text = Global.base_bread + "\n" + Global.main_filling 
	for text in Global.toppings_list:
		extras_list.text = "\n".join(Global.toppings_list)
		

func generate_bread()-> void:
	if instanced_scenes_bread.is_empty():
		return
	for i in range(spawn_count_bread):
		var random_scene: PackedScene = instanced_scenes_bread.pick_random()
		
		var instance: RigidBody2D = random_scene.instantiate()
		#var random_x: float = randf_range(0, spawn_size.x)
		#var random_y: float = randf_range(0, spawn_size.y)
		instance.position = Vector2(300, 300)
		
		add_child(instance)

func generate_main_filling()-> void:
	if instanced_scenes_toppings.is_empty():
		return
	for i in range(spawn_count_toppings):
		var random_scene: PackedScene = instanced_scenes_toppings.pick_random()
		
		var instance: RigidBody2D = random_scene.instantiate()
		#var random_x: float = randf_range(0, spawn_size.x)
		#var random_y: float = randf_range(0, spawn_size.y)
		instance.position = Vector2(300, 250)
		
		add_child(instance)

func generate_topping_one()-> void:
	if instanced_scenes_toppings.is_empty():
		return
	for i in range(spawn_count_toppings):
		var random_scene: PackedScene =instanced_scenes_toppings.pick_random()
		
		var instance: RigidBody2D = random_scene.instantiate()
		#var random_x: float = randf_range(0, spawn_size.x)
		#var random_y: float = randf_range(0, spawn_size.y)
		instance.position = Vector2(300, 200)
		
		add_child(instance)
		
func generate_topping_two()-> void:
	if instanced_scenes_toppings.is_empty():
		return
	for i in range(spawn_count_toppings):
		var random_scene: PackedScene =instanced_scenes_toppings.pick_random()
		
		var instance: RigidBody2D = random_scene.instantiate()
		#var random_x: float = randf_range(0, spawn_size.x)
		#var random_y: float = randf_range(0, spawn_size.y)
		instance.position = Vector2(300, 150)
		
		add_child(instance)
		
func generate_inner_bread()-> void:
	if instanced_scenes_bread.is_empty():
		return
	if Global.base_bread == "Rye":
		var instance = instanced_scenes_bread[0].instantiate()
		instance.position = Vector2(300, 125)
		print("copied")
		add_child(instance)
	elif Global.base_bread == "Wheat":
		var instance = instanced_scenes_bread[1].instantiate()
		instance.position = Vector2(300, 125)
		print("copied")
		add_child(instance)
	elif Global.base_bread == "Sourdough":
		var instance = instanced_scenes_bread[2].instantiate()
		instance.position = Vector2(300, 125)
		print("copied")
		add_child(instance)
		
func generate_topping_three()-> void:
	if instanced_scenes_toppings.is_empty():
		return
	for i in range(spawn_count_toppings):
		var random_scene: PackedScene =instanced_scenes_toppings.pick_random()
		
		var instance: RigidBody2D = random_scene.instantiate()
		#var random_x: float = randf_range(0, spawn_size.x)
		#var random_y: float = randf_range(0, spawn_size.y)
		instance.position = Vector2(300, 100)
		
		add_child(instance)
		
func generate_topping_four()-> void:
	if instanced_scenes_toppings.is_empty():
		return
	for i in range(spawn_count_toppings):
		var random_scene: PackedScene =instanced_scenes_toppings.pick_random()
		
		var instance: RigidBody2D = random_scene.instantiate()
		#var random_x: float = randf_range(0, spawn_size.x)
		#var random_y: float = randf_range(0, spawn_size.y)
		instance.position = Vector2(300, 75)
		
		add_child(instance)

func generate_top_bread()-> void:
	if instanced_scenes_bread.is_empty():
		return
	if Global.base_bread == "Rye":
		var instance = instanced_scenes_bread[0].instantiate()
		instance.position = Vector2(300, 50)
		print("copied")
		add_child(instance)
	elif Global.base_bread == "Wheat":
		var instance = instanced_scenes_bread[1].instantiate()
		instance.position = Vector2(300, 50)
		print("copied")
		add_child(instance)
	elif Global.base_bread == "Sourdough":
		var instance = instanced_scenes_bread[2].instantiate()
		instance.position = Vector2(300, 50)
		print("copied")
		add_child(instance)
	
func generate_topper()-> void:
	if instanced_topper.is_empty():
		return
	for i in range(spawn_count_topper):
		var random_scene: PackedScene =instanced_topper.pick_random()
		
		var instance: RigidBody2D = random_scene.instantiate()
		#var random_x: float = randf_range(0, spawn_size.x)
		#var random_y: float = randf_range(0, spawn_size.y)
		instance.position = Vector2(300, -100)
		
		add_child(instance)



func generate_sandwich():
	generate_bread()
	generate_main_filling()	
	generate_topping_one()
	generate_topping_two()
	generate_inner_bread()
	generate_topping_three()
	generate_topping_four()
	generate_top_bread()
	generate_topper()
	
	


func _on_button_pressed() -> void:
	get_tree().call_group("Instanced", "queue_free")
	Global.toppings_list.clear()
	generate_sandwich()
