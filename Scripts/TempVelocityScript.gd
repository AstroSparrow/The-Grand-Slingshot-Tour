extends RigidBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	print("Spacecraft Absolute Velocity = ", linear_velocity.length())
	print("Spacecraft-Planet Relative Velocity", linear_velocity.length() - Global.game_data["PlanetAbsoluteVelocity"])
	
