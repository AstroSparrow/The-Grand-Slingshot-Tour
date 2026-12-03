extends RigidBody2D
var OrbitalVelocity = 0
var PhysicsWorks = true
@export var ThrustForce: float = 800.0
@export var RotationForce: float = 10000.0
#@export var MainHomingPosition: Vector2 = Vector2(200, 200)
@export var TotalFuel: float = 200.0
var RemainingFuel: float = TotalFuel
@export var FuelConsumeRate: float = 20.0
@export var MoonSwitchArea: Area2D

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
	
	if (Input.is_action_just_pressed("DebugExtraFuel")):
		RemainingFuel = TotalFuel
		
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
	PhysicsWorks = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_moon_scene_switch_area_body_entered(body: RigidBody2D) -> void:
	var AreaEnterDirection: Vector2 = (global_position - MoonSwitchArea.global_position).normalized()
	var MoonEnterOrientation: float = global_rotation
	var MoonEnterVelocity: Vector2 = linear_velocity
	var MoonEnterAngularVelocity: float = angular_velocity
	print("Earth (Direction): ", AreaEnterDirection)
	print("Earth (Velocity): ", MoonEnterVelocity)
	print("Earth (Angular): ", MoonEnterAngularVelocity)
	print("Earth (Orientation): ", MoonEnterOrientation)
	Global.game_data["Mission1:MoonEnterDirection"] = AreaEnterDirection
	Global.game_data["Mission1:MoonEnterVelocity"] = MoonEnterVelocity
	Global.game_data["Mission1:MoonEnterOrientation"] = MoonEnterOrientation
	Global.game_data["Mission1:MoonEnterAngular"] = MoonEnterAngularVelocity
	get_tree().change_scene_to_file("res://Scenes/Missions/Transition Scene.tscn")


func _on_player_bounds_body_exited(body: RigidBody2D) -> void:
	get_tree().change_scene_to_file("res://Scenes/Missions/MissionFailed.tscn")
