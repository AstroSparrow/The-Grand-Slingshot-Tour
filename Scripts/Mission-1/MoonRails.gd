extends Node2D

@export var OrbitRadius: float = 8000.0
@export var GravityParam: float = Global.game_data["GravityParam"]
@export var MoonArea: Area2D

var OrbitAngle: float = 0.0
var OrbitSpeed: float = 0.0
var PlannerEnabledBool: bool = false
var TakePlannerOldOrbitAngleBool: bool = false
var OrbitAnglePlanner: float = 0.0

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
	
	if (PlannerEnabledBool == true):
		Global.game_data["PlannerProgramEnter:MoonOrbitAngle"] = OrbitAngle
		PlannerEnabledBool = false #This small Bool not being set to False before was causing so many issues (Well not that many considering some of the others lol) with the Moon not returning to it's Position before the planner started
	
	if (TakePlannerOldOrbitAngleBool == true):
		OrbitAngle = OrbitAnglePlanner
		TakePlannerOldOrbitAngleBool = false
	
	#print("Node2D Says Position: ", position)
	#print("Node2D Says Global Position: ", global_position)

func _on_planner_controller_planner_program_firing_up(delta: float) -> void:
	PlannerEnabledBool = true

func _on_planner_controller_exiting_planner(delta: float) -> void:
	OrbitAnglePlanner = Global.game_data["PlannerProgramEnter:MoonOrbitAngle"]
	TakePlannerOldOrbitAngleBool = true
	
func _on_spacecraft_planner_restart() -> void:
	OrbitAnglePlanner = Global.game_data["PlannerProgramEnter:MoonOrbitAngle"]
	TakePlannerOldOrbitAngleBool = true
