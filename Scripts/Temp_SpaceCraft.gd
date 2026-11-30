extends RigidBody2D
var OrbitalVelocity = 0
var PhysicsWorks = true
@export var ThrustForce: float = 4000.0
@export var RotationForce: float = 42000.0

func _physics_process(delta: float) -> void:
	if (Global.game_data.has("Radius") == true and PhysicsWorks == true):
		var Radius = Global.game_data["Radius"]
		var OrbitalVelocity = sqrt(Global.game_data["GravityParam"]/Radius)
		var PlanetUnitVectorPerpendicular = Global.game_data["PlanetUnitVector"].orthogonal()
		var InitialVel = Vector2(PlanetUnitVectorPerpendicular * OrbitalVelocity)
		linear_velocity = InitialVel
		PhysicsWorks = false
		
	var TurningInput = Input.get_axis("RotateLeft", "RotateRight")
	apply_torque(TurningInput * RotationForce)
	
	if Input.is_action_pressed("Thrust"):
		var Thrust = Vector2.UP.rotated(global_rotation)
		apply_central_force(Thrust * ThrustForce)
		
	if Input.is_action_pressed("ReverseThrust"):
		var ReverseThrust = Vector2.DOWN.rotated(global_rotation)
		apply_central_force(ReverseThrust * ThrustForce)
		
	print("Spacecraft Absolue Velocity = ", linear_velocity)
	if (Global.game_data.has("Radius")):
		print("Distance from Planet = ", Global.game_data["Radius"])

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
