extends Node2D

const TEXTURE_HOUSE_1 = preload("res://textures/house1.png")
const TEXTURE_HOUSE_2 = preload("res://textures/house2.png")
const TEXTURE_HOUSE_3 = preload("res://textures/house3.png")
const TEXTURE_HOUSE_4 = preload("res://textures/house4.png")
const TEXTURE_DESTROYED_1 = preload("res://textures/house1_destroyed.png")
const TEXTURE_DESTROYED_2 = preload("res://textures/house2_destroyed.png")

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
		houseTexture = TEXTURE_HOUSE_1
		destroyedTexture = TEXTURE_DESTROYED_1
	elif houseType == 1:
		houseTexture = TEXTURE_HOUSE_2
		destroyedTexture = TEXTURE_DESTROYED_2
	elif houseType == 2:
		houseTexture = TEXTURE_HOUSE_3
		destroyedTexture = TEXTURE_DESTROYED_1
	elif houseType == 3:
		houseTexture = TEXTURE_HOUSE_4
		destroyedTexture = TEXTURE_DESTROYED_2
	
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
		$FireGPUParticles2D.emitting = true
	else:
		$TextureRect.texture = houseTexture
		$FireGPUParticles2D.emitting = false
