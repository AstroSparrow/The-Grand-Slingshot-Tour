extends RigidBody2D
var OrbitalVelocity = 0
var PhysicsWorks = true
@export var ThrustForce: float = 800.0
@export var RotationForce: float = 10000.0
#@export var MainHomingPosition: Vector2 = Vector2(200, 200)
var RemainingFuel: float = Global.game_data["RemainingFuel-Mission1"]
@export var FuelConsumeRate: float = 20.0

func _enter_tree() -> void:
	var SpacecraftEnterDirection: Vector2 = Global.game_data["Mission1:MoonEnterDirection"]
	var SpacecraftEnterVelocity: Vector2 = Global.game_data["Mission1:MoonEnterVelocity"]
	var SpacecraftEnterOrientation: float = Global.game_data["Mission1:MoonEnterOrientation"]
	var SpacecraftEnterAngularVelocity: float = Global.game_data["Mission1:MoonEnterAngular"]
	
	print("Moon (Coordinates): ", SpacecraftEnterDirection)
	print("Moon (Velocity): ", SpacecraftEnterVelocity)
	print("Moon (Orientation): ", SpacecraftEnterOrientation)
	print("Moon (Angular): ", SpacecraftEnterAngularVelocity)
	
	global_position = SpacecraftEnterDirection * 2000
	linear_velocity = SpacecraftEnterVelocity
	angular_velocity = SpacecraftEnterAngularVelocity
	global_rotation = SpacecraftEnterOrientation

func _physics_process(delta: float) -> void:
	'''
	if (Global.game_data.has("Radius") == true and PhysicsWorks == true):
		var Radius = Global.game_data["Radius"]
		var OrbitalVelocity = sqrt(Global.game_data["GravityParam"]/Radius)
		var PlanetUnitVectorPerpendicular = Global.game_data["PlanetUnitVector"].orthogonal()
		var InitialVel = Vector2(PlanetUnitVectorPerpendicular * OrbitalVelocity)
		linear_velocity = InitialVel
		PhysicsWorks = false
	'''	
	var TurningInput = Input.get_axis("RotateLeft", "RotateRight")
	apply_torque(TurningInput * RotationForce)
	
	if (Input.is_action_pressed("Thrust") and RemainingFuel > 0.0):
		var Thrust = Vector2.UP.rotated(global_rotation)
		apply_central_force(Thrust * ThrustForce)
		RemainingFuel = RemainingFuel - FuelConsumeRate * delta
		
	if (Input.is_action_pressed("ReverseThrust") and RemainingFuel > 0.0):
		var ReverseThrust = Vector2.DOWN.rotated(global_rotation)
		apply_central_force(ReverseThrust * ThrustForce)
		RemainingFuel = RemainingFuel - FuelConsumeRate * delta
		
	if (Input.is_action_pressed("StopRotation")):
		var RotationStopTorqueDirection = -sign(angular_velocity)
		apply_torque(RotationStopTorqueDirection * RotationForce)
		
	if (Input.is_action_pressed("StopMovement")):
		var AbsoluteVelocityBreakingForceDirection = -sign(linear_velocity)
		apply_central_force(AbsoluteVelocityBreakingForceDirection * ThrustForce)
		
	Global.game_data["RemainingFuel-Mission1"] = RemainingFuel
	'''
	if (Input.is_action_pressed("GoHomeNOW!")):
		var DirectionsToHome: Vector2 = (MainHomingPosition - global_position).normalized()
		var DistanceToHome: float = global_position.distance_to(MainHomingPosition)
		print(DistanceToHome)
		var GoHomeForce = DirectionsToHome * ThrustForce
		apply_central_force(GoHomeForce)
		'''
	#print("Spacecraft Absolue Velocity = ", linear_velocity)
	#if (Global.game_data.has("Radius")):
		#print("Distance from Planet = ", Global.game_data["Radius"])

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_moon_scene_switch_area_body_entered(body: Node2D) -> void:
	get_tree().change_scene_to_file("res://Scenes/Missions/Transition Scene.tscn")
