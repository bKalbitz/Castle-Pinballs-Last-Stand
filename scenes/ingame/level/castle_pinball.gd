extends AbstractLevel

const LEFT_100 = preload("res://textures/left_castle.png")
const RIGHT_100 = preload("res://textures/right_castle.png")
const LEFT_80 = preload("res://textures/left_castle_80.png")
const RIGHT_80 = preload("res://textures/right_castle_80.png")
const LEFT_60 = preload("res://textures/left_castle_60.png")
const RIGHT_60 = preload("res://textures/right_castle_60.png")
const LEFT_40 = preload("res://textures/left_castle_40.png")
const RIGHT_40 = preload("res://textures/right_castle_40.png")
const LEFT_20 = preload("res://textures/left_castle_20.png")
const RIGHT_20 = preload("res://textures/right_castle_20.png")
const LEFT_0 = preload("res://textures/left_castle_0.png")
const RIGHT_0 = preload("res://textures/right_castle_0.png")
const LEFT_TEXTURES = [LEFT_0, LEFT_20, LEFT_40, LEFT_60, LEFT_80, LEFT_100]
const RIGHT_TEXTURES = [RIGHT_0, RIGHT_20, RIGHT_40, RIGHT_60, RIGHT_80, RIGHT_100]
var currenlHealthIndex = LEFT_TEXTURES.size() - 1


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var houseArray = []
	houseArray.append_array($RightBorder/HouseNode2D.get_children())
	houseArray.append_array($LeftBoarder/HouseNode2D.get_children())
	houseArray.shuffle()
	for i in houseArray.size():
		var d:int = float(i) / float(houseArray.size()) * 100.0
		var h = houseArray[i]
		if h.has_method("setDestroyed"):
			h.destroyByHealthMark = d


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_level_bottom_area_entered(area: Area2D) -> void:
	if area.has_method("leaveTable"):
		area.leaveTable() # Replace with function body.


func _on_level_bottom_body_entered(body: Node2D) -> void:
	if body.has_method("leaveTable"):
		body.leaveTable()

func getLeftFlipper() -> Flipper:
	return $LeftFlipper

func getRightFlipper() -> Flipper:
	return $RightFlipper

func getEnemyMoveTo() -> Vector2:
	return $LevelBottom/OutOfBounds.position
	
func getLaunchArea() -> Area2D:
	return $LaunchArea2D

func getEnemySpawnPosX() -> int:
	return 200
	
func getEnemySpawnOffsetX() -> int:
	return 1000

func getEnemySpawnPosY() -> int:
	return 100
	
func getEnemySpawnOffsetY() -> int:
	return 200

func getLevelName() -> String:
	return "Castle Pinball"
	
func setPlayerHealth(currentHealth: float, maxHealth: float) -> void:
	var relativeHealth = currentHealth/maxHealth
	var updatedHealhIndex = LEFT_TEXTURES.size() - 1
	if relativeHealth <= 0.8:
		updatedHealhIndex = updatedHealhIndex - 1
	if relativeHealth <= 0.6:
		updatedHealhIndex = updatedHealhIndex - 1
	if relativeHealth <= 0.4:
		updatedHealhIndex = updatedHealhIndex - 1
	if relativeHealth <= 0.2:
		updatedHealhIndex = updatedHealhIndex - 1
	if relativeHealth <= 0.05:
		relativeHealth = 0
		updatedHealhIndex = 0
	
	updateHouses($RightBorder/HouseNode2D.get_children(), relativeHealth * 100)
	updateHouses($LeftBoarder/HouseNode2D.get_children(), relativeHealth * 100)
	if updatedHealhIndex == currenlHealthIndex:
		return
	currenlHealthIndex = updatedHealhIndex
	$LeftBoarder/CastleTexture.texture = LEFT_TEXTURES[currenlHealthIndex]
	$RightBorder/CastleTexture.texture = RIGHT_TEXTURES[currenlHealthIndex]

func updateHouses(houses: Array[Node], playerHealth: int) -> void:
	for house in houses:
		if house.has_method("setDestroyed"):
			house.setDestroyed(house.destroyByHealthMark >= playerHealth)
