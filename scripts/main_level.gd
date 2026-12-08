extends Node2D
@onready var base_list: Label = $BaseList

@onready var extras_list: Label = $ExtrasList
@onready var ingredient_timer: Timer = $IngredientTimer

@export var instanced_scenes_bread: Array[PackedScene] = []
@export var instanced_scenes_protein: Array[PackedScene] = []
@export var instanced_scenes_lettuce: Array[PackedScene] = []
@export var instanced_scenes_veggies: Array[PackedScene] = []
@export var instanced_scenes_cheeses: Array[PackedScene] = []
@export var instanced_scenes_sauce: Array[PackedScene] = []
@export var instanced_topper: Array[PackedScene] = []
@export var spawn_count_bread: int = 1
@export var spawn_count_sauce: int = 1
@export var spawn_count_toppings: int = 1
@export var spawn_count_topper: int = 1
@export var spawn_size: Vector2 = Vector2(200,200)

var height_offset: float = 100

func _ready() -> void:
	pass


func _process(delta: float) -> void:
		base_list.text = "Ingredients:\n"
		extras_list.text = "\n".join(Global.toppings_list)


func generate_bread()-> void:
	if instanced_scenes_bread.is_empty():
		return
	for i in range(spawn_count_bread):
		var random_scene: PackedScene = instanced_scenes_bread.pick_random()
		
		var instance: RigidBody2D = random_scene.instantiate()
		instance.position = Vector2(300, -50)
		add_child(instance)
		await instance.ready

func generate_base_sauce()-> void:
	if instanced_scenes_sauce.is_empty():
		return
	for i in range(spawn_count_sauce):
		var random_scene: PackedScene = instanced_scenes_sauce.pick_random()
		
		var instance: RigidBody2D = random_scene.instantiate()
		instance.position = Vector2(300, -50)
		add_child(instance)		

func generate_base_lettuce()-> void:
	if instanced_scenes_lettuce.is_empty():
		return
	for i in range(spawn_count_toppings):
		var random_scene: PackedScene = instanced_scenes_lettuce.pick_random()
		
		var instance: RigidBody2D = random_scene.instantiate()
		instance.position = Vector2(300, -50)
		add_child(instance)
		

func generate_protein()-> void:
	if instanced_scenes_protein.is_empty():
		return
	var random_protein_count = randf_range(0, 2)
	for i in random_protein_count:
		var random_scene: PackedScene =instanced_scenes_protein.pick_random()
		
		var instance: RigidBody2D = random_scene.instantiate()
		instance.position = Vector2(300, -50 - (i * height_offset))
		add_child(instance)
	

func generate_cheese()-> void:
	if instanced_scenes_cheeses.is_empty():
		return
	var random_cheese_count = randf_range(0, 2)
	for i in random_cheese_count:
		var random_scene: PackedScene =instanced_scenes_cheeses.pick_random()
		
		var instance: RigidBody2D = random_scene.instantiate()
		instance.position = Vector2(300, -50 - (i * height_offset))
		add_child(instance)
		
		
func generate_veggies()-> void:
	if instanced_scenes_veggies.is_empty():
		return
	var random_veggie_count = randf_range(0, 2)
	for i in random_veggie_count:
		var random_scene: PackedScene =instanced_scenes_veggies.pick_random()
		
		var instance: RigidBody2D = random_scene.instantiate()
		instance.position = Vector2(300, -50 - (i * height_offset))
		add_child(instance)
		
		
func generate_upper_bread()-> void:
	if instanced_scenes_bread.is_empty():
		return
	if Global.base_bread == "Rye":
		var instance = instanced_scenes_bread[0].instantiate()
		instance.position = Vector2(300, -50)
		add_child(instance)
	elif Global.base_bread == "Wheat":
		var instance = instanced_scenes_bread[1].instantiate()
		instance.position = Vector2(300,-50)
		add_child(instance)
	elif Global.base_bread == "Sourdough":
		var instance = instanced_scenes_bread[2].instantiate()
		instance.position = Vector2(300, -50)
		add_child(instance)
	
func generate_topper()-> void:
	if instanced_topper.is_empty():
		return
	for i in range(spawn_count_topper):
		var random_scene: PackedScene =instanced_topper.pick_random()
		
		var instance: RigidBody2D = random_scene.instantiate()
		instance.position = Vector2(300, -50)
		add_child(instance)

func generate_sandwich():
	generate_bread()
	ingredient_timer.start()
	await ingredient_timer.timeout
	generate_base_sauce()
	ingredient_timer.start()
	await ingredient_timer.timeout
	generate_base_lettuce()
	ingredient_timer.start()
	await ingredient_timer.timeout
	generate_veggies()
	ingredient_timer.start()
	await ingredient_timer.timeout
	generate_protein()
	ingredient_timer.start()
	await ingredient_timer.timeout
	generate_cheese()
	ingredient_timer.start()
	await ingredient_timer.timeout
	generate_upper_bread()
	ingredient_timer.start()
	await ingredient_timer.timeout
	generate_base_sauce()
	ingredient_timer.start()
	await ingredient_timer.timeout
	generate_base_lettuce()
	ingredient_timer.start()
	await ingredient_timer.timeout
	generate_protein()
	ingredient_timer.start()
	await ingredient_timer.timeout
	generate_cheese()
	ingredient_timer.start()
	await ingredient_timer.timeout
	generate_veggies()
	ingredient_timer.start()
	await ingredient_timer.timeout
	generate_upper_bread()
	ingredient_timer.start()
	await ingredient_timer.timeout
	generate_topper()
	
	


func _on_button_pressed() -> void:
	get_tree().call_group("Instanced", "queue_free")
	Global.toppings_list.clear()
	generate_sandwich()
