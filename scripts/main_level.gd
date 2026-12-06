extends Node2D
@onready var base_list: Label = $BaseList

@onready var extras_list: Label = $ExtrasList

@export var instanced_scenes_bread: Array[PackedScene] = []
@export var instanced_scenes_protein: Array[PackedScene] = []
@export var instanced_scenes_lettuce: Array[PackedScene] = []
@export var instanced_scenes_veggies: Array[PackedScene] = []
@export var instanced_scenes_cheeses: Array[PackedScene] = []
@export var instanced_scenes_sauce: Array[PackedScene] = []
@export var instanced_topper: Array[PackedScene] = []
@export var spawn_count_bread: int = 1
@export var spawn_count_toppings: int = 1
@export var spawn_count_topper: int = 1
@export var spawn_size: Vector2 = Vector2(200,200)


func _ready() -> void:
	pass


func _process(delta: float) -> void:
	if Global.main_filling != "" and Global.base_bread != "":
		base_list.text = Global.main_filling + " on\n"  + Global.base_bread 
	for text in Global.toppings_list:
		extras_list.text = "\n".join(Global.toppings_list)
		

func generate_bread()-> void:
	if instanced_scenes_bread.is_empty():
		return
	for i in range(spawn_count_bread):
		var random_scene: PackedScene = instanced_scenes_bread.pick_random()
		
		var instance: RigidBody2D = random_scene.instantiate()
		instance.position = Vector2(300, 300)
		add_child(instance)

func generate_base_lettuce()-> void:
	if instanced_scenes_lettuce.is_empty():
		return
	for i in range(spawn_count_toppings):
		var random_scene: PackedScene = instanced_scenes_lettuce.pick_random()
		
		var instance: RigidBody2D = random_scene.instantiate()
		instance.position = Vector2(300, 250)
		add_child(instance)

func generate_protein()-> void:
	if instanced_scenes_protein.is_empty():
		return
	for i in range(spawn_count_toppings):
		var random_scene: PackedScene =instanced_scenes_protein.pick_random()
		
		var instance: RigidBody2D = random_scene.instantiate()
		instance.position = Vector2(300, 200)
		add_child(instance)

func generate_cheese()-> void:
	if instanced_scenes_cheeses.is_empty():
		return
	for i in range(spawn_count_toppings):
		var random_scene: PackedScene =instanced_scenes_cheeses.pick_random()
		
		var instance: RigidBody2D = random_scene.instantiate()
		instance.position = Vector2(300, 150)
		add_child(instance)
		
func generate_veggies_one()-> void:
	if instanced_scenes_veggies.is_empty():
		return
	for i in range(spawn_count_toppings):
		var random_scene: PackedScene =instanced_scenes_veggies.pick_random()
		
		var instance: RigidBody2D = random_scene.instantiate()
		instance.position = Vector2(300, 100)
		add_child(instance)
		
func generate_inner_bread()-> void:
	if instanced_scenes_bread.is_empty():
		return
	if Global.base_bread == "Rye":
		var instance = instanced_scenes_bread[0].instantiate()
		instance.position = Vector2(300, 50)
		add_child(instance)
	elif Global.base_bread == "Wheat":
		var instance = instanced_scenes_bread[1].instantiate()
		instance.position = Vector2(300,50)
		add_child(instance)
	elif Global.base_bread == "Sourdough":
		var instance = instanced_scenes_bread[2].instantiate()
		instance.position = Vector2(300, 50)
		add_child(instance)
	
		
func generate_lettuce_2()-> void:
	if instanced_scenes_lettuce.is_empty():
		return
	
	for i in range(spawn_count_toppings):
		var random_scene: PackedScene =instanced_scenes_lettuce.pick_random()
		
		var instance: RigidBody2D = random_scene.instantiate()
		instance.position = Vector2(300, 0)
		add_child(instance)
		
func generate_protein_two()-> void:
	if instanced_scenes_protein.is_empty():
		return
	
	for i in range(spawn_count_toppings):
		var random_scene: PackedScene =instanced_scenes_protein.pick_random()
		
		var instance: RigidBody2D = random_scene.instantiate()
		instance.position = Vector2(300, -50)
		add_child(instance)
		
func generate_veggies_two()-> void:
	if instanced_scenes_veggies.is_empty():
		return
	
	for i in range(spawn_count_toppings):
		var random_scene: PackedScene =instanced_scenes_veggies.pick_random()
		
		var instance: RigidBody2D = random_scene.instantiate()
		instance.position = Vector2(300, -100)
		add_child(instance)

func generate_top_bread()-> void:
	if instanced_scenes_bread.is_empty():
		return
	if Global.base_bread == "Rye":
		var instance = instanced_scenes_bread[0].instantiate()
		instance.position = Vector2(300, -150)
		add_child(instance)
	elif Global.base_bread == "Wheat":
		var instance = instanced_scenes_bread[1].instantiate()
		instance.position = Vector2(300, -150)
		add_child(instance)
	elif Global.base_bread == "Sourdough":
		var instance = instanced_scenes_bread[2].instantiate()
		instance.position = Vector2(300, -150)
		add_child(instance)
	
func generate_topper()-> void:
	if instanced_topper.is_empty():
		return
	for i in range(spawn_count_topper):
		var random_scene: PackedScene =instanced_topper.pick_random()
		
		var instance: RigidBody2D = random_scene.instantiate()
		instance.position = Vector2(300, -200)
		add_child(instance)



func generate_sandwich():
	generate_bread()
	generate_base_lettuce()
	generate_protein()
	generate_cheese()
	generate_veggies_one()
	generate_inner_bread()
	generate_lettuce_2()
	generate_protein_two()
	generate_veggies_two()
	generate_top_bread()
	generate_topper()
	
	


func _on_button_pressed() -> void:
	get_tree().call_group("Instanced", "queue_free")
	Global.toppings_list.clear()
	generate_sandwich()
