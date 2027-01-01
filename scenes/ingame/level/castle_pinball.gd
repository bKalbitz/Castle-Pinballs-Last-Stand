extends AbstractLevel

var currenlHealthState = 100

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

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
	var updatedHealhState = 100
	if relativeHealth <= 0.8:
		updatedHealhState = 80
	if relativeHealth <= 0.6:
		updatedHealhState = 60
	if relativeHealth <= 0.4:
		updatedHealhState = 40
	if relativeHealth <= 0.2:
		updatedHealhState = 20
	if relativeHealth <= 0.1:
		updatedHealhState = 0
		
	if updatedHealhState == currenlHealthState:
		return
	currenlHealthState = updatedHealhState
	_updateDestructionIndicators()
	
func _updateDestructionIndicators():
	if currenlHealthState == 100:
		$RightBorder/CastleTexture.texture = RIGHT_100
		$LeftBoarder/CastleTexture.texture = LEFT_100
	elif currenlHealthState == 80:
		$RightBorder/CastleTexture.texture = RIGHT_80
		$LeftBoarder/CastleTexture.texture = LEFT_80
	elif currenlHealthState == 60:
		$RightBorder/CastleTexture.texture = RIGHT_60
		$LeftBoarder/CastleTexture.texture = LEFT_60
	elif currenlHealthState == 40:
		$RightBorder/CastleTexture.texture = RIGHT_40
		$LeftBoarder/CastleTexture.texture = LEFT_40
	elif currenlHealthState == 20:
		$RightBorder/CastleTexture.texture = RIGHT_20
		$LeftBoarder/CastleTexture.texture = LEFT_20
	elif currenlHealthState == 0:
		$RightBorder/CastleTexture.texture = RIGHT_0
		$LeftBoarder/CastleTexture.texture = LEFT_0
		
	updateHouses($RightBorder/HouseNode2D.get_children())
	updateHouses($LeftBoarder/HouseNode2D.get_children())
	
func updateHouses(houses: Array[Node]) -> void:
	for house in houses:
		if house.has_method("setDestroyed"):
			house.setDestroyed(house.destroyByHealthMark >= currenlHealthState)
