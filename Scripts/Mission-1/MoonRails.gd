extends Node2D

@export var OrbitRadius: float = 8000.0
@export var GravityParam: float = Global.game_data["GravityParam"]
@export var MoonArea: Area2D

var OrbitAngle: float = 0.0
var OrbitSpeed: float = 0.0

func _ready() -> void:
	Global.game_data["Mission-1_MoonOrbitRadius"] = OrbitRadius
	OrbitSpeed = sqrt(
		GravityParam / pow(OrbitRadius, 3)
	) * 10

func _physics_process(delta: float) -> void:

	OrbitAngle += OrbitSpeed * delta

	position = Vector2(
		cos(OrbitAngle),
		sin(OrbitAngle)
	) * OrbitRadius
	
	#print("Node2D Says Position: ", position)
	#print("Node2D Says Global Position: ", global_position)
