extends Node2D
@onready var base_list: Label = $BaseList
@onready var platform: AnimatableBody2D = $Platform
@onready var serve: Button = $Serve
@onready var vegetarian: Button = $Dietary/Vegetarian
@onready var vegan: Button = $Dietary/Vegan
@onready var button: Button = $Button
@onready var no_restrictions: Button = $Dietary/NoRestrictions
@onready var dagwood: Button = $Size/Dagwood
@onready var small: Button = $Size/Small
@onready var error: Label = $Error
@onready var error_sound: AudioStreamPlayer = $ErrorSound
@onready var sandwich_success: AudioStreamPlayer = $SandwichSuccess
@onready var order_up: AudioStreamPlayer = $OrderUp
@onready var start_screen: ColorRect = $StartScreen
@onready var turn_on: AudioStreamPlayer = $TurnOn


@onready var extras_list: Label = $ExtrasList
@onready var ingredient_timer: Timer = $IngredientTimer
@onready var wait: Label = $Wait

@export var instanced_scenes_bread: Array[PackedScene] = []
@export var instanced_scenes_protein: Array[PackedScene] = []
@export var instanced_scences_veg_protein: Array[PackedScene] = []
@export var instanced_scences_vegan_protein: Array[PackedScene] = []
@export var instanced_scenes_lettuce: Array[PackedScene] = []
@export var instanced_scenes_extras: Array[PackedScene] = []
@export var instanced_scenes_cheeses: Array[PackedScene] = []
@export var instanced_scenes_sauce: Array[PackedScene] = []
@export var instanced_topper: Array[PackedScene] = []
@export var spawn_count_bread: int = 1
@export var spawn_count_sauce: int = 1
@export var spawn_count_topper: int = 1
@export var button_group: ButtonGroup
@export var button_group_size: ButtonGroup

var height_offset: float = 100

func _ready() -> void:
	serve.hide()
	error.visible = false


func _process(delta: float) -> void:
	if Global.sandwich_active == false and Global.serving == false:
		button.show()
		for button in button_group.get_buttons():
			button.disabled = false
		for button in button_group_size.get_buttons():
			button.disabled = false
	if Global.sandwich_active == true:
		button.hide()
		for button in button_group.get_buttons():
			button.disabled = true
		for button in button_group_size.get_buttons():
			button.disabled = true
	if Global.sandwich_exists == true:
		serve.show()
	if Global.serving == true:
		serve.hide()
	base_list.text = str(Global.sandwich_type) + " " + str(Global.sandwich_size) + "\n" +"Ingredients: "
	extras_list.text = "\n".join(Global.toppings_list)
	
	if Global.sandwich_active == false and Global.serving == false:
		wait.text = "READY TO MAKE"
	if Global.sandwich_active == true and Global.serving == false:
		wait.text = "SANDWICH IN PROCESS"
	if Global.sandwich_active == true and Global.serving == false and Global.ready_to_serve == true:
		wait.text = "READY TO SERVE"
	if Global.sandwich_active == true and Global.serving == true:
		wait.text = "SERVING SANDWICH"
		
		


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
	for i in range(spawn_count_bread):
		var random_scene: PackedScene = instanced_scenes_lettuce.pick_random()
		
		var instance: RigidBody2D = random_scene.instantiate()
		instance.position = Vector2(300, -50)
		add_child(instance)			

func generate_top_lettuce()-> void:
	if instanced_scenes_lettuce.is_empty():
		return
	if Global.base_green == "Iceberg":
		var instance = instanced_scenes_lettuce[0].instantiate()
		instance.position = Vector2(300, -50)
		add_child(instance)
	elif Global.base_green == "Romaine":
		var instance = instanced_scenes_lettuce[1].instantiate()
		instance.position = Vector2(300,-50)
		add_child(instance)
	elif Global.base_green == "Spring Mix":
		var instance = instanced_scenes_lettuce[2].instantiate()
		instance.position = Vector2(300,-50)
		add_child(instance)
		

func generate_protein()-> void:
	if instanced_scenes_protein.is_empty():
		return
	var random_protein_count = randi_range(1, 2)
	for i in random_protein_count:
		var random_scene: PackedScene =instanced_scenes_protein.pick_random()
		
		var instance: RigidBody2D = random_scene.instantiate()
		instance.position = Vector2(300, -50 - (i * height_offset))
		add_child(instance)

func generate_veg_protein()-> void:
	if instanced_scences_veg_protein.is_empty():
		return
	var random_protein_count = randi_range(0, 2)
	for i in random_protein_count:
		var random_scene: PackedScene =instanced_scences_veg_protein.pick_random()
		
		var instance: RigidBody2D = random_scene.instantiate()
		instance.position = Vector2(300, -50 - (i * height_offset))
		add_child(instance)	
		
func generate_vegan_protein()-> void:
	if instanced_scences_vegan_protein.is_empty():
		return
	var random_protein_count = randi_range(0, 2)
	for i in random_protein_count:
		var random_scene: PackedScene =instanced_scences_vegan_protein.pick_random()
		
		var instance: RigidBody2D = random_scene.instantiate()
		instance.position = Vector2(300, -50 - (i * height_offset))
		add_child(instance)	

func generate_cheese()-> void:
	if instanced_scenes_cheeses.is_empty():
		return
	var random_cheese_count = randi_range(1, 2)
	for i in random_cheese_count:
		var random_scene: PackedScene =instanced_scenes_cheeses.pick_random()
		
		var instance: RigidBody2D = random_scene.instantiate()
		instance.position = Vector2(300, -50 - (i * height_offset))
		add_child(instance)
		
		
func generate_extras()-> void:
	if instanced_scenes_extras.is_empty():
		return
	var random_extras_count = randi_range(1, 2)
	for i in random_extras_count:
		var random_scene: PackedScene =instanced_scenes_extras.pick_random()
		
		var instance: RigidBody2D = random_scene.instantiate()
		instance.position = Vector2(300, -50 - (i * height_offset))
		add_child(instance)
		
		
func generate_upper_bread()-> void:
	if instanced_scenes_bread.is_empty():
		return
	if Global.base_bread == "Pumpernickel":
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
	elif Global.base_bread == "Marble Rye":
		var instance = instanced_scenes_bread[3].instantiate()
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
	if Global.sandwich_active == false:
		Global.sandwich_active = true
		generate_bread()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_base_sauce()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_base_lettuce()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_extras()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_protein()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_cheese()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_extras()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_upper_bread()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_base_sauce()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_top_lettuce()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_protein()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_cheese()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_extras()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_upper_bread()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_topper()
		ingredient_timer.start()
		await ingredient_timer.timeout
		Global.sandwich_exists = true
		Global.ready_to_serve = true
		untoggle_buttons()

func generate_small_sandwich():
	if Global.sandwich_active == false:
		Global.sandwich_active = true
		generate_bread()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_base_sauce()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_base_lettuce()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_extras()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_protein()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_cheese()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_extras()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_upper_bread()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_topper()
		ingredient_timer.start()
		await ingredient_timer.timeout
		Global.sandwich_exists = true
		Global.ready_to_serve = true
		untoggle_buttons()
	
func generate_veg_sandwich():
	if Global.sandwich_active == false:
		Global.sandwich_active = true
		generate_bread()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_base_sauce()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_base_lettuce()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_extras()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_veg_protein()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_cheese()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_extras()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_upper_bread()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_base_sauce()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_top_lettuce()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_veg_protein()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_cheese()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_extras()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_upper_bread()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_topper()
		ingredient_timer.start()
		await ingredient_timer.timeout
		Global.sandwich_exists = true
		Global.ready_to_serve = true
		untoggle_buttons()

func generate_small_veg_sandwich():
	if Global.sandwich_active == false:
		Global.sandwich_active = true
		generate_bread()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_base_sauce()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_base_lettuce()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_extras()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_veg_protein()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_cheese()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_extras()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_upper_bread()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_topper()
		ingredient_timer.start()
		await ingredient_timer.timeout
		Global.sandwich_exists = true
		Global.ready_to_serve = true
		untoggle_buttons()

func generate_vegan_sandwich():
	if Global.sandwich_active == false:
		Global.sandwich_active = true
		generate_bread()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_base_sauce()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_base_lettuce()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_extras()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_vegan_protein()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_cheese()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_extras()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_upper_bread()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_base_sauce()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_top_lettuce()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_vegan_protein()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_cheese()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_extras()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_upper_bread()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_topper()
		ingredient_timer.start()
		await ingredient_timer.timeout
		Global.sandwich_exists = true
		Global.ready_to_serve = true
		untoggle_buttons()

func generate_small_vegan_sandwich():
	if Global.sandwich_active == false:
		Global.sandwich_active = true
		generate_bread()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_base_sauce()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_base_lettuce()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_extras()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_vegan_protein()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_cheese()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_extras()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_upper_bread()
		ingredient_timer.start()
		await ingredient_timer.timeout
		generate_topper()
		ingredient_timer.start()
		await ingredient_timer.timeout
		Global.sandwich_exists = true
		Global.ready_to_serve = true
		untoggle_buttons()


func _on_button_pressed() -> void:
	if Global.make_vegetarian == true and Global.make_dagwood == true:
		error.visible = false
		sandwich_success.play()
		if Global.sandwich_active == false and Global.sandwich_exists == false and Global.serving == false:
			generate_veg_sandwich()
		if Global.sandwich_active == false and Global.sandwich_exists == true and Global.serving == false:
			Global.toppings_list.clear()
			generate_veg_sandwich()
		if Global.sandwich_active == true:
			return
	elif Global.make_vegan == true and Global.make_dagwood == true:
		error.visible = false
		sandwich_success.play()
		if Global.sandwich_active == false and Global.sandwich_exists == false and Global.serving == false:
			generate_vegan_sandwich()
		if Global.sandwich_active == false and Global.sandwich_exists == true and Global.serving == false:
			Global.toppings_list.clear()
			generate_vegan_sandwich()
		if Global.sandwich_active == true:
			return
	elif Global.make_no_restrictions == true and Global.make_dagwood == true:
		error.visible = false
		sandwich_success.play()
		if Global.sandwich_active == false and Global.sandwich_exists == false and Global.serving == false:
			generate_sandwich()
		if Global.sandwich_active == false and Global.sandwich_exists == true and Global.serving == false:
			Global.toppings_list.clear()
			generate_sandwich()
		if Global.sandwich_active == true:
			return
	elif Global.make_vegetarian == true and Global.make_small == true:
		error.visible = false
		sandwich_success.play()
		if Global.sandwich_active == false and Global.sandwich_exists == false and Global.serving == false:
			generate_small_veg_sandwich()
		if Global.sandwich_active == false and Global.sandwich_exists == true and Global.serving == false:
			Global.toppings_list.clear()
			generate_small_veg_sandwich()
		if Global.sandwich_active == true:
			return
	elif Global.make_vegan == true and Global.make_small == true:
		error.visible = false
		sandwich_success.play()
		if Global.sandwich_active == false and Global.sandwich_exists == false and Global.serving == false:
			generate_small_vegan_sandwich()
		if Global.sandwich_active == false and Global.sandwich_exists == true and Global.serving == false:
			Global.toppings_list.clear()
			generate_small_vegan_sandwich()
		if Global.sandwich_active == true:
			return
	elif Global.make_no_restrictions == true and Global.make_small == true:
		error.visible = false
		sandwich_success.play()
		if Global.sandwich_active == false and Global.sandwich_exists == false and Global.serving == false:
			generate_small_sandwich()
		if Global.sandwich_active == false and Global.sandwich_exists == true and Global.serving == false:
			Global.toppings_list.clear()
			generate_small_sandwich()
		if Global.sandwich_active == true:
			return
	else:
		error.visible = true
		error_sound.play()
		

func _on_serve_pressed() -> void:
	if Global.sandwich_exists == true:
		order_up.play()
		Global.serving = true
		Global.ready_to_serve = false
		print (Global.serving)
		var tween_remove = create_tween()
		tween_remove.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
		tween_remove.tween_property(platform, "position:x", -600, 3.0)
		await tween_remove.finished
		get_tree().call_group("Instanced", "queue_free")
		Global.toppings_list.clear()
		Global.sandwich_active = false
		Global.sandwich_exists = false
		Global.sandwich_type = ""
		Global.sandwich_size = ""
		var tween_return = create_tween()
		tween_return.tween_property(platform, "position:x",0, 3.0)
		await tween_return.finished
		Global.serving = false


func _on_vegetarian_toggled(toggled_on: bool) -> void:
	if toggled_on:
		Global.make_vegetarian = true
		Global.sandwich_type = "Vegetarian"
	else:
		Global.make_vegetarian = false
		


func _on_vegan_toggled(toggled_on: bool) -> void:
	if toggled_on:
		Global.make_vegan = true
		Global.sandwich_type = "Vegan"
	else:
		Global.make_vegan = false
		

func untoggle_buttons()-> void:
	if not button_group:
		return
	for button in button_group.get_buttons():
		button.button_pressed = false		
	if not button_group_size:
		return
	for button in button_group_size.get_buttons():
		button.button_pressed = false

func _on_no_restrictions_toggled(toggled_on: bool) -> void:
	if toggled_on:
		Global.make_no_restrictions = true
		Global.sandwich_type = "Anything"
	else:
		Global.make_no_restrictions = false
		


func _on_dagwood_toggled(toggled_on: bool) -> void:
	if toggled_on:
		Global.make_dagwood = true
		Global.sandwich_size = "Dagwood"
	else:
		Global.make_dagwood = false
		


func _on_small_toggled(toggled_on: bool) -> void:
	if toggled_on:
		Global.make_small = true
		Global.sandwich_size = "Regular"
	else:
		Global.make_small = false
		


func _on_begin_pressed() -> void:
	start_screen.queue_free()
	turn_on.play()
