extends Node2D

@export var OrbitRadius: float = 1000.0
@export var GravityParam: float = Global.game_data["GravityParam"]

var OrbitAngle: float = 0.0
var OrbitSpeed: float = 0.0

func _ready() -> void:
	OrbitSpeed = sqrt(
		GravityParam / pow(OrbitRadius, 3)
	)

func _physics_process(delta: float) -> void:

	OrbitAngle += OrbitSpeed * delta

	position = Vector2(
		cos(OrbitAngle),
		sin(OrbitAngle)
	) * OrbitRadius
