extends RigidBody2D
@export var ThrustForce: float = 800.0
@export var RotationForce: float = 10000.0
var CrashedBool: bool = false
@export var TotalFuel: float = 200.0
var RemainingFuel: float = TotalFuel
@export var FuelConsumeRate: float = 20.0
@export var MoonSwitchArea: Area2D
@export var PlayerCrashedText: Label
@export var RetryText: Label
var PlannerEnabledBool: bool = false
var PlannerPoints: int = 0
signal PlayerCrashed()
var InputHoldTime: float = 0.0
signal PlannerPointInputTimeEnteredGlobal()
var PlannerRestartHoldTime: float = 0.0
signal PlannerRestart()
var CanInititatePlannerRestart: bool = true
var ThrustTime: float = 0.0
@export var ThrustTimeText: Label
var ThrustTimeRoundedOff: float = 0.0
var ProgradeVector: Vector2
var RetrogradeVector: Vector2
@export var ProgradeRetrogradeText: RichTextLabel
var ProgradeBool: bool = false
var RetrogradeBool: bool = false
var CurrentSpacecraftPosition: Vector2
var PreviousSpacecraftPosition: Vector2
var RadialInBool: bool = false
var RadialOutBool: bool = false
var VelocityVector : Vector2

'''
#---------------------Variables Comment-Graveyard (Some may Arise from the Dead later, So bewar!)---------------------------
@export var PlannerCrashText: Label
@export var PlannerCrashTextRetry: Label
@export var MainHomingPosition: Vector2 = Vector2(200, 200)
var TargetAngle: float = 0.0
var AngleDifference: float = 0.0
var PlannerEnabledAndCrashBool: bool = false
var PlannerAddPoint: bool = false
var PreviousPlannerPointDoneBool: bool = true
@export var OrbitalLine: Line2D
var NumberOfPointsInOrbitalTrail: int = 0
'''

#Function for when the Physics Engine Ramps (Fires) up!
func _physics_process(delta: float) -> void:
	CurrentSpacecraftPosition = global_position
	VelocityVector = CurrentSpacecraftPosition - PreviousSpacecraftPosition
	ProgradeVector = (CurrentSpacecraftPosition - PreviousSpacecraftPosition).normalized()
	RetrogradeVector = (PreviousSpacecraftPosition - global_position).normalized()
	if (VelocityVector.length_squared() > 0.0000001):
		if (RadialOutBool == true):
			ProgradeRetrogradeText.show()
			ProgradeRetrogradeText.text = "[pulse] [color='#f7e687'] [Rotation Locked to Radial Out] [/color] [/pulse]" #Did these by Complete Accident lol, It's a bug in the Prograde vector logic, But now it's a Feature :D
			global_rotation = Global.game_data["VectorToTheGravitySource"].angle() - deg_to_rad(90)
		elif (RadialInBool == true):
			ProgradeRetrogradeText.show()
			ProgradeRetrogradeText.text = "[pulse] [color='#3ad8f7'] [Rotation Locked to Radial In] [/color] [/pulse]" #Did these by Complete Accident lol, It's a bug in the Retrograde vector logic
			global_rotation = Global.game_data["VectorToTheGravitySource"].angle() + deg_to_rad(90)
		elif (ProgradeBool == true):
			ProgradeRetrogradeText.show()
			ProgradeRetrogradeText.text = "[pulse] [color='#a7e3ad'] [Rotation Locked to Prograde] [/color] [/pulse]"
			global_rotation = RetrogradeVector.angle() - deg_to_rad(90)
		elif (RetrogradeBool == true):
			ProgradeRetrogradeText.show()
			ProgradeRetrogradeText.text = "[pulse] [color='#f70036'] [Rotation Locked to Retrograde] [/color] [/pulse]"
			global_rotation = RetrogradeVector.angle() + deg_to_rad(90)
		else:
			ProgradeRetrogradeText.hide()
			ProgradeRetrogradeText.text = ""
	'''
	if (Global.game_data.has("OrbitalTrails-NumberOfPoints")):
		NumberOfPointsInOrbitalTrail = Global.game_data["OrbitalTrails-NumberOfPoints"]
		ProgradeVector = (global_position - OrbitalLine.points[NumberOfPointsInOrbitalTrail - 1]).normalized()
		RetrogradeVector = (OrbitalLine.points[NumberOfPointsInOrbitalTrail - 1] - global_position).normalized()
		if (ProgradeBool == true):
			#TargetAngle = ProgradeVector.angle()
			#AngleDifference = wrapf(TargetAngle - global_rotation, -PI, PI)
			global_rotation = ProgradeVector.angle()
			#apply_torque(AngleDifference * RotationForce)
			ProgradeRetrogradeText.show()
			ProgradeRetrogradeText.text = "[pulse] [color='#a7e3ad'] [Rotation Locked to Prograde] [/color] [/pulse]"
		elif (RetrogradeBool == true):
			#TargetAngle = RetrogradeVector.angle()
			#AngleDifference = wrapf(TargetAngle - global_rotation, -PI, PI)
			global_rotation = RetrogradeVector.angle()
			#apply_torque(AngleDifference * RotationForce)
			ProgradeRetrogradeText.show()
			ProgradeRetrogradeText.text = "[pulse] [color='#f70036'] [Rotation Locked to Retrograde] [/color] [/pulse]"
		else:
			ProgradeRetrogradeText.hide()
			ProgradeRetrogradeText.text = ""
			#TargetAngle = 0.0
			#AngleDifference = 0.0
		'''
	if (CrashedBool == false and (ProgradeBool == false and RetrogradeBool == false and RadialInBool == false and RadialOutBool == false)):
		var TurningInput = Input.get_axis("RotateLeft", "RotateRight")
		apply_torque(TurningInput * RotationForce)
	
	if (Input.is_action_pressed("Thrust") and RemainingFuel > 0.0 and CrashedBool == false):
		var Thrust = Vector2.UP.rotated(global_rotation)
		apply_central_force(Thrust * ThrustForce)
		RemainingFuel = RemainingFuel - FuelConsumeRate * delta
		ThrustTime = ThrustTime + delta
		ThrustTimeRoundedOff = snapped(ThrustTime, 0.01)
		ThrustTimeText.show()
		ThrustTimeText.text = "Thrusting for: " + str(ThrustTimeRoundedOff) + " Seconds"
	else:
		ThrustTime = 0.0
		ThrustTimeText.hide()
		
	if (Input.is_action_just_pressed("SetRotationPrograde") and (RetrogradeBool == false and RadialInBool == false and RadialOutBool == false) and CrashedBool == false):
		ProgradeBool = not ProgradeBool
	elif (Input.is_action_just_pressed("SetRotationRetrograde") and (ProgradeBool == false and RadialInBool == false and RadialOutBool == false) and CrashedBool == false):
		RetrogradeBool = not RetrogradeBool
	elif (Input.is_action_just_pressed("SetRotationRadialIn") and (ProgradeBool == false and RetrogradeBool == false and RadialOutBool == false) and CrashedBool == false):
		RadialInBool = not RadialInBool
	elif (Input.is_action_just_pressed("SetRotationRadialOut") and (ProgradeBool == false and RetrogradeBool == false and RadialInBool == false) and CrashedBool == false):
		RadialOutBool = not RadialOutBool

	'''
	if (Input.is_action_pressed("ReverseThrust") and RemainingFuel > 0.0 and CrashedBool == false):
		var ReverseThrust = Vector2.DOWN.rotated(global_rotation)
		apply_central_force(ReverseThrust * ThrustForce)
		RemainingFuel = RemainingFuel - FuelConsumeRate * delta
	'''
	if (Input.is_action_pressed("StopRotation") and CrashedBool == false):
		var RotationStopTorqueDirection = -sign(angular_velocity)
		apply_torque(RotationStopTorqueDirection * RotationForce)
		
	if (Input.is_action_pressed("StopMovement")):
		var AbsoluteVelocityBreakingForceDirection = -sign(linear_velocity)
		apply_central_force(AbsoluteVelocityBreakingForceDirection * ThrustForce)
	
	if (Input.is_action_just_pressed("DebugExtraFuel")):
		RemainingFuel = TotalFuel
		
	if (Input.is_action_just_pressed("Thrust") and PlannerEnabledBool == true):
		PlannerPoints = PlannerPoints + 1
		Global.planner_data["Planner:Point%s-Position" % PlannerPoints] = global_position
		Global.planner_data["Planner:Point%s-Orientation" % PlannerPoints] = global_rotation_degrees
		InputHoldTime = 0.0
		
	if (Input.is_action_pressed("Thrust") and PlannerEnabledBool == true):
		InputHoldTime = InputHoldTime + delta
		
	if (Input.is_action_just_released("Thrust") and PlannerEnabledBool == true):
		Global.planner_data["Planner:Point%s-ThrustTime" % PlannerPoints] = InputHoldTime
		PlannerPointInputTimeEnteredGlobal.emit()
		
	if (((Input.is_action_pressed("RetryMission") and PlannerEnabledBool == true) and CanInititatePlannerRestart == true) and CrashedBool == false):
		PlannerRestartHoldTime = PlannerRestartHoldTime + delta
		if (PlannerRestartHoldTime > 2.0):
			PlannerRestart.emit()
			var SpacecraftPlannerExitVelocity = Global.game_data["PlannerProgramEnter:SpacecraftLinearVelocity"]
			var SpacecraftPlannerExitOrientation = Global.game_data["PlannerProgramEnter:SpacecraftOrientation"]
			var SpacecraftPlannerExitAngularVelocity = Global.game_data["PlannerProgramEnter:SpacecraftAngularVelocity"]
			var SpacecraftPlannerExitPosition = Global.game_data["PlannerProgramEnter:SpacecraftPosition"]
			var SpacecraftPlanneExitRemainingFuel = Global.game_data["PlannerProgramEnter:SpacecraftRemainingFuel"]
	
			linear_velocity = SpacecraftPlannerExitVelocity
			global_rotation = SpacecraftPlannerExitOrientation
			angular_velocity = SpacecraftPlannerExitAngularVelocity
			RemainingFuel = SpacecraftPlanneExitRemainingFuel
			global_position = SpacecraftPlannerExitPosition
			PlannerRestartHoldTime = 0.0
			CanInititatePlannerRestart = false
	if  (Input.is_action_just_released("RetryMission") and PlannerEnabledBool == true):
		CanInititatePlannerRestart = true

	'''
	if ((Input.is_action_pressed("Thrust") and PlannerEnabledBool == true) and PreviousPlannerPointDoneBool == true):
		PlannerAddPoint = true
	if (Input.is_action_just_released("Thrust")):
		Global.planner_data["Planner:Point%s-ThrustTime" % PlannerPoints] = InputHoldTime
		PlannerPointInputTimeEnteredGlobal.emit()
		InputHoldTime = 0.0
		
	if (PlannerAddPoint == true and PreviousPlannerPointDoneBool == true):
		InputHoldTime = InputHoldTime + delta
		PlannerPoints = PlannerPoints + 1
		Global.planner_data["Planner:Point%s-Position" % PlannerPoints] = global_position
		Global.planner_data["Planner:Point%s-Orientation" % PlannerPoints] = global_rotation_degrees
		#Global.planner_data["Planner:Point%s-ThrustDirection" % PlannerPoints] = "Forward"
		PlannerAddPoint = false
		PreviousPlannerPointDoneBool = true
	''' #HOLY THERE WERE TOO MANY BOOLEANS!! I couldn't mentally follow the Logic to debug this Monstrosity of a code block.... *huff*
	#Guess this is where "Sleeping on it till the Next day" comes from. I guess i could've seen through the flawed logic if i wasn't working for 8 Hours continuously and was fresh mentally lol. But i don't have that Luxury rn... I have a deadline to chase!
	
	if (PlannerEnabledBool == true):
		Global.game_data["CurrentPlannerPoints"] = PlannerPoints

	PreviousSpacecraftPosition = CurrentSpacecraftPosition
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
	RetryText.hide()
	PlayerCrashedText.hide()
	CrashedBool = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (Input.is_action_just_pressed("RetryMission") and CrashedBool == true):
		Global.game_data.erase("Radius")
		Global.game_data.erase("OrbitalTrails-NumberOfPoints")
		get_tree().change_scene_to_file("res://Scenes/Missions/Mission - 1 (Earth - Moon).tscn")

#Function called when the Spacecraft enters into the SOI of the Moon/Celestial Body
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

#Function called when the Spacecraft exits the defined Bounds of the Level
func _on_player_bounds_body_exited(body: RigidBody2D) -> void:
	get_tree().change_scene_to_file("res://Scenes/Missions/MissionFailed.tscn")

#Function called when the Spacecraft Crashes into the Earth
func _on_earths_surface_body_entered(body: RigidBody2D) -> void:
	if (PlannerEnabledBool == false):
		PlayerCrashed.emit()
		PlayerCrashedText.show()
		RetryText.show()
		CrashedBool = true

#Function called when Entering the Planner Mode
func _on_planner_controller_planner_program_firing_up(delta: float) -> void:
	Global.game_data["PlannerProgramEnter:SpacecraftLinearVelocity"] = linear_velocity
	Global.game_data["PlannerProgramEnter:SpacecraftPosition"] = global_position
	Global.game_data["PlannerProgramEnter:SpacecraftAngularVelocity"] = angular_velocity
	Global.game_data["PlannerProgramEnter:SpacecraftOrientation"] = global_rotation
	Global.game_data["PlannerProgramEnter:SpacecraftRemainingFuel"] = RemainingFuel
	#print("Physical Parameters Stored to the Global GameData!", angular_velocity, global_rotation, linear_velocity, global_position, RemainingFuel)

	PlannerPoints = 0
	PlannerEnabledBool = true

#Function called when Exiting the Planner
func _on_planner_controller_exiting_planner(delta: float) -> void:
	var SpacecraftPlannerExitVelocity = Global.game_data["PlannerProgramEnter:SpacecraftLinearVelocity"]
	var SpacecraftPlannerExitOrientation = Global.game_data["PlannerProgramEnter:SpacecraftOrientation"]
	var SpacecraftPlannerExitAngularVelocity = Global.game_data["PlannerProgramEnter:SpacecraftAngularVelocity"]
	var SpacecraftPlannerExitPosition = Global.game_data["PlannerProgramEnter:SpacecraftPosition"]
	var SpacecraftPlanneExitRemainingFuel = Global.game_data["PlannerProgramEnter:SpacecraftRemainingFuel"]
	
	linear_velocity = SpacecraftPlannerExitVelocity
	global_rotation = SpacecraftPlannerExitOrientation
	angular_velocity = SpacecraftPlannerExitAngularVelocity
	RemainingFuel = SpacecraftPlanneExitRemainingFuel
	global_position = SpacecraftPlannerExitPosition
	
	PlannerEnabledBool = false
	
