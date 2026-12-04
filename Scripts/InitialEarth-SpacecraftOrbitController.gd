extends StaticBody2D

var OrbitalVelocity: float = 0.0
var ApplyOrbitalVelocity: bool = true
@export var OrbitalRadius: float = 200.0
var InitialSpacecraftPosition: Vector2 = Vector2(-180, 90)
@export var Spacecraft: RigidBody2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Spacecraft.global_position = InitialSpacecraftPosition
	ApplyOrbitalVelocity = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	if (Global.game_data.has("Radius") == true and ApplyOrbitalVelocity == true):
		var Radius = Global.game_data["Radius"]
		print(Radius)
		var OrbitalVelocity = sqrt(Global.game_data["GravityParam"]/Radius)
		var PlanetUnitVectorPerpendicular = Global.game_data["PlanetUnitVector"].orthogonal()
		var InitialVelocity = Vector2(PlanetUnitVectorPerpendicular * OrbitalVelocity)
		Spacecraft.linear_velocity = InitialVelocity
		ApplyOrbitalVelocity = false
