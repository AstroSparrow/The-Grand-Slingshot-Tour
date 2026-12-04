extends Line2D

@export var BodyToBeProjected: RigidBody2D
@export var GravityMainSource: Node2D
var GravityParam = Global.game_data["GravityParam"]
var CrashedBool: bool = false

@export var PredictionSteps: float = 20
@export var PreditcionTimeStep: float = 0.2
var DistanceFromPlanet: float = 60.0
var ShowPathPredictionBool: bool = false

func _physics_process(delta: float) -> void:
	clear_points()
	if (Global.game_data.has("Radius") == true):
		DistanceFromPlanet = Global.game_data["Radius"]
	PredictionSteps = min(DistanceFromPlanet * 0.6, 400.0)
	var SimPosition = BodyToBeProjected.global_position
	var SimVelocity = BodyToBeProjected.linear_velocity
	
	if (Input.is_action_just_pressed("ShowPathPrediction")):
		ShowPathPredictionBool = not ShowPathPredictionBool

	for i in range(PredictionSteps):
		var Direction = GravityMainSource.global_position - SimPosition
		var DistanceSquare = Direction.length_squared()
		
		if (DistanceSquare < 1.0):
			break
		
		var Acceleration = (Direction.normalized() * GravityParam / DistanceSquare)
		
		SimVelocity += Acceleration * PreditcionTimeStep
		SimPosition += SimVelocity * PreditcionTimeStep
		
		if ((Input.is_action_pressed("Thrust") or Input.is_action_pressed("ReverseThrust") or ShowPathPredictionBool == true) and CrashedBool == false):
			add_point(to_local(SimPosition))
			
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_spacecraft_player_crashed() -> void:
	CrashedBool = true
