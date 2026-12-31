extends Node2D

var destroyed: bool = false
var destroyByHealthMark: int = 0
var houseType:int = 0
var houseTexture: Texture2D
var destroyedTexture: Texture2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	houseType = randi() % 4
	destroyByHealthMark = (randi() % 5) * 20 
	if houseType == 0:
		houseTexture = load("res://textures/house1.png")
		destroyedTexture = load("res://textures/house1_destroyed.png")
	elif houseType == 1:
		houseTexture = load("res://textures/house2.png")
		destroyedTexture = load("res://textures/house1_destroyed.png")
	elif houseType == 2:
		houseTexture = load("res://textures/house3.png")
		destroyedTexture = load("res://textures/house1_destroyed.png")
	elif houseType == 3:
		houseTexture = load("res://textures/house4.png")
		destroyedTexture = load("res://textures/house1_destroyed.png")
	
	$TextureRect.texture = houseTexture

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func setDestroyed(_destroyed: bool) -> void:
	if _destroyed == destroyed:
		return
	
	destroyed = _destroyed
	if destroyed:
		$TextureRect.texture = destroyedTexture
	else:
		$TextureRect.texture = houseTexture
