extends RigidBody2D

@export var ThrustForce: float = 20000.0
@export var RotationForce: float = 42000.0

func _physics_process(delta: float) -> void:
	var TurningInput = Input.get_axis("RotateLeft", "RotateRight")
	apply_torque(TurningInput * RotationForce)
	
	if (Input.is_action_pressed("Thrust")):
		var Thrust = Vector2.UP.rotated(global_rotation)
		apply_central_force(Thrust * ThrustForce)
		
	if (Input.is_action_pressed("ReverseThrust")):
		var ReverseThrust = Vector2.DOWN.rotated(global_rotation)
		apply_central_force(ReverseThrust * ThrustForce)
		
	if (Input.is_action_pressed("StopRotation")):
		var RotationStopTorqueDirection = -sign(angular_velocity)
		apply_torque(RotationStopTorqueDirection * RotationForce)
		
	if (Input.is_action_pressed("StopMovement")):
		var AbsoluteVelocityBreakingForceDirection = -sign(linear_velocity)
		apply_central_force(AbsoluteVelocityBreakingForceDirection * ThrustForce)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
