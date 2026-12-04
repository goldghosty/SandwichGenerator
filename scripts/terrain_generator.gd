extends Node2D

var rng = RandomNumberGenerator.new()

@export var noise: FastNoiseLite
@export var width: int = 512
@export var height : int = 512
@export var noise_scale : float = 0.1
@export var water_height: float = -0.1
@export var sand_height: float = -0.05
@export var dirt_height: float = 0.0
@export var terrain: TileMapLayer

func _ready() -> void:
	create_terrain()

func generate_seed():
	noise.seed = rng.randi()
	
	
func create_terrain():
	generate_seed()
	await get_tree().process_frame
	terrain.clear()
	for x in range(width):
		for y in range(height):
			var n2d = noise.get_noise_2d(x * noise_scale, y * noise_scale)
			if n2d < water_height:
				terrain.set_cell(Vector2i(x, y), 0, Vector2i(1, 1))
			elif n2d < sand_height and n2d >= water_height:
				terrain.set_cell(Vector2i(x, y), 0, Vector2i(1, 0))
			elif n2d < dirt_height and n2d >= sand_height:
				terrain.set_cell(Vector2i(x, y), 0, Vector2i(0, 0))
			else:
				terrain.set_cell(Vector2i(x, y), 0, Vector2i(0, 1))
