class_name Flipper extends RigidBody2D

const INFANTERY_SPACING = 64

const RIGHT_TOP_RAD = -135
const LEFT_TOP_RAD = -45
const RIGHT_BOTTOM_RAD = -192
const LEFT_BOTTOM_RAD = 12

const Infantery = preload("res://scenes/ingame/player/infantery.tscn")

var rotationSpeed = IngameConfig.playerConfig.flipperRotationSpeed
var pressed = false
var damage = IngameConfig.playerConfig.flipperDamage
@export var right_side = false
@export var input_key = "flipper_left"
@export var initial_deg = 12
@export var max_rotation = 67
var internalRotation = 0.0
var maxRotation = deg_to_rad(max_rotation)
var rotationChanged = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	PlayerUpgradeUtils.connect("upgradeLoaded", Callable(self, "_on_upgradeLoaded"))
	rotation = deg_to_rad(initial_deg)
	internalRotation = 0.0
	rotationChanged = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed(input_key):
		rotationChanged = true
		if right_side:
			if internalRotation <= maxRotation:
				var rotDelta:float = rotationSpeed * delta * -1
				internalRotation += rotDelta
				rotate(rotDelta)
		else:
			if internalRotation >= maxRotation * -1:
				var rotDelta:float = rotationSpeed * delta
				internalRotation += rotDelta
				rotate(rotDelta)
		if not pressed:
			pressed = true
			hitEnemies()
			if not $FlipperSound.playing:
				$FlipperSound.play()
	else:
		pressed = false
		if right_side:
			if rotationChanged && internalRotation >= 0.0:
				rotationChanged = false
				internalRotation = 0.0
				rotation = deg_to_rad(initial_deg)
		else:
			if rotationChanged && internalRotation <= 0.0:
				rotationChanged = false
				internalRotation = 0.0
				rotation = deg_to_rad(initial_deg)

func hitEnemies() -> void:
	var areas = $HitArea.get_overlapping_areas()
	for area in areas:
		if area.has_method("applyDamage"):
			area.applyDamage(damage, "basic")

func _on_upgradeLoaded(icon: UpgradeIcon) -> void:
	if PlayerUpgradeUtils.UpgradeType.CHARGE == icon.upgrade:
		var count = PlayerUpgradeUtils.upgrades[PlayerUpgradeUtils.UpgradeType.CHARGE]
		for i in count:
			var infantery = Infantery.instantiate();
			infantery.position = Vector2(position.x + INFANTERY_SPACING * i * (-1 if right_side else 1), position.y)
			get_parent().add_child(infantery)
		icon.startTimer()
	pass
